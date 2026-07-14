From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speedtest-tracker: scheduled tests are not shown in UI
Date: Tue, 14 Jul 2026 07:34:47 +0000
Message-ID: <528418.c4966521220@nixpkgs.nixlore.dev>
In-Reply-To: <528418@nixpkgs.nixlore.dev>
References: <528418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528418#issuecomment-4966521220
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I use this config:
```nix
services.speedtest-tracker = {
      enable = true;
      enableNginx = true;
      virtualHost = "https://example.com";
      settings = {
        APP_KEY_FILE = "${config.age.secrets.speedtest-app-key.path}";
        DB_PASSWORD_FILE = "${config.age.secrets.speedtest-db-password.path}";
        MAIL_PASSWORD_FILE = "${config.age.secrets.speedtest-mail-password.path}";
        MAIL_USERNAME = "user@example.com";
        ASSET_URL = "https://example.com";
        APP_LOCALE = "de_DE";
        CHART_DATETIME_FORMAT = "d.m.Y H:i";
        DATETIME_FORMAT = "d.m.Y H:i";
        PRUNE_RESULTS_OLDER_THAN = 90;
        DB_CONNECTION = "mariadb";
        DB_HOST = "db";
        DB_DATABASE = "speedtest";
        DB_USERNAME = "speedtest";
        APP_TIMEZONE = "Europe/Berlin";
        DISPLAY_TIMEZONE = "Europe/Berlin";
        SPEEDTEST_SERVERS = "473518";
        SPEEDTEST_BLOCKED_SERVERS = "31469,24802,4087,28148,58266";
        MAIL_MAILER = "smtp";
        MAIL_HOST = "smtp.example.com";
        MAIL_PORT = 465;
        MAIL_ENCRYPTION = "SSL";
        MAIL_FROM_ADDRESS = "fromaddress@example.com";
        MAIL_FROM_NAME = "fromname@example.com";
      };
    };
```
Here are the logs:
speedtest-tracker-scheduler:
```log
Jul 14 09:00:36 host systemd[1]: Starting Speedtest Tracker scheduler...
Jul 14 09:00:37 host mr7lzq7s15qhj1jdhxlvyjdx3xf6wpg5-speedtest-tracker-schedule-run.sh[3761]:   2026-07-14 09:00:37 Running [Callback] ......................... 3.72ms DONE
Jul 14 09:00:37 host systemd[1]: speedtest-tracker-scheduler.service: Deactivated successfully.
Jul 14 09:00:37 host systemd[1]: Finished Speedtest Tracker scheduler.
Jul 14 09:00:37 host systemd[1]: speedtest-tracker-scheduler.service: Consumed 603ms CPU time over 1.017s wall clock time, 62.1M memory peak, 1.5M memory swap peak, 212M read from disk, 3M written to disk.
```
speedtest-tracker-queue-worker: `Jul 14 08:29:24 host systemd[1]: Started Speedtest Tracker queue worker.`
speedtest-tracker-setup:
```log
Jul 14 08:29:21 host systemd[1]: Starting speedtest-tracker-setup.service...
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:    INFO  Discovering packages.
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   blade-ui-kit/blade-heroicons .......................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   blade-ui-kit/blade-icons .............................................. DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   codewithdennis/filament-simple-alert .................................. DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/actions ...................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/filament ..................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/forms ........................................................ DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/infolists .................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/notifications ................................................ DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/query-builder ................................................ DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/schemas ...................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/spatie-laravel-settings-plugin ............................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/support ...................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/tables ....................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   filament/widgets ...................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   kirschbaum-development/eloquent-power-joins ........................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   laravel-notification-channels/telegram ................................ DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   laravel/sanctum ....................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   livewire/livewire ..................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   lorisleiva/laravel-actions ............................................ DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   lorisleiva/lody ....................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   nesbot/carbon ......................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   nunomaduro/termwind ................................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   ryangjchandler/blade-capture-directive ................................ DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   saloonphp/laravel-plugin .............................................. DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   secondnetwork/blade-tabler-icons ...................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   spatie/laravel-json-api-paginate ...................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   spatie/laravel-query-builder .......................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   spatie/laravel-settings ............................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[319]:   spatie/laravel-webhook-server ......................................... DONE
Jul 14 08:29:22 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[331]:    INFO  Nothing to migrate.
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:    INFO  Clearing cached bootstrap files.
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   config ......................................................... 7.48ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   cache .......................................................... 5.26ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   compiled ....................................................... 0.78ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   events ......................................................... 0.45ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   routes ......................................................... 0.43ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   views ......................................................... 11.59ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   blade-icons .................................................... 0.21ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   filament ....................................................... 0.82ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[334]:   laravel-settings ............................................... 0.15ms DONE
Jul 14 08:29:23 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[337]:    INFO  Blade templates cached successfully.
Jul 14 08:29:24 host bpbwi2x55cgpcp1a3ag6kq30387ks02d-speedtest-tracker-maintenance.sh[340]:    INFO  Configuration cached successfully.
Jul 14 08:29:24 host systemd[1]: Finished speedtest-tracker-setup.service.
```
As you see, the scheduler started at 9, here is a screenshot from the GUI:
https://github.com/user-attachments/assets/6ee60fd6-e95f-4eff-b57a-1017bfd70a53
So no speedtest at 9 here.

My workaround:
```nix
speedtest-tracker-scheduler.serviceConfig = {
          EnvironmentFile = config.age.secrets.speedtest-schedule-api-key.path;
          ExecStart = lib.mkForce "${pkgs.bash}/bin/sh -c '${pkgs.curl}/bin/curl -X POST -H \"Authorization: Bearer $API_KEY\" -H \"Content-Type: application/json\" \"https://example.com/api/v1/speedtests/run?server_id=473518\"'";
        };
```
Also to mention:
- The default speedtestintervall (every minute) is quite aggressive and can lead into trouble (test is not finished when a new one should run, consumes the whole bandwith), maybe set it to 1 hour
- I use:
    ```nix
    speedtest-tracker-setup = {
          after = lib.mkForce [ "network-online.target" ];
        };
    ```
    Because I use an external DB and it seems nice that we have the network online before testing speed, right?
- Only for completnes, I overwrite the timer too:
    ```nix
   timers.speedtest-tracker-scheduler.timerConfig = lib.mkForce {
        RandomizedDelaySec = "10min";
        OnCalendar = [
          "*-*-* *:25"
          "*-*-* *:55"
        ];
        Persistent = true;
      };
   ```
