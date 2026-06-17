#!/bin/bash

case "$1" in
    --date)
        date
        ;;
    --logs)
        # Jeśli podano liczbę, użyj jej, jeśli nie - domyślnie 100
        ile=${2:-100}
        for ((i=1; i<=ile; i++)); do
            echo "Plik: log$i.txt, Skrypt: $0, Data: $(date)" > "log$i.txt"
        done
        echo "Utworzono $ile plików."
        ;;
    --help)
        echo "Dostępne opcje: --date, --logs [liczba], --help"
        ;;
    *)
        echo "Nieznana opcja. Użyj --help"
        ;;
esac
case "$1" in
    --date | -d) # to obsługuje oba: --date oraz -d
        date
        ;;
    --logs | -l)
        # ... Twoja logika logów ...
        ;;
    --help | -h)
        # ... Twoja pomoc ...
        ;;
    --init)
        # Tutaj dopisz logikę --init (kopiowanie plików/ustawianie PATH)
        ;;
    --error)
        # Tutaj dopisz logikę dla errorów
        ;;
esac