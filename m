From: "altano" <altano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: 25.11 database migration race condition
Date: Thu, 27 Nov 2025 12:06:51 +0000
Message-ID: <465573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465573
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

I was upgrading from 25.05 to 25.11 and my syncthing-init service was failing during the upgrade. Syncthing v2 does a database migration and, if the migration takes too long, the `merge-syncthing-config` bash script (syncthing-init's ExecStart script) will just get nonsense back from the 127.0.0.1:8384 API calls and blow up. It looks like it needs to wait for the syncthing API to be fully up after the database migration and there's no code that does that as far as I can tell.

After adding a `systemd.services.syncthing-init.serviceConfig.ExecStartPre` that waits for the API to return valid JSON, I was able to activate my 25.11 profile. The database migration took roughly 126 seconds after which merge-syncthing-config was able to run without errors. Here's my syncthing module:
```nix
{
  options.hostConfig.services.syncthing = {
    # ...
  };

  config = {
    # ...

    systemd.services.syncthing-init =
      lib.mkIf (cfg.enable && config.services.syncthing.settings != { })
        {
          serviceConfig = {
            # ...

            # Fix syncthing-init timing issues during v2 database migration
            # Wait for Syncthing API to return valid JSON (not migration status text)
            ExecStartPre = pkgs.writeShellScript "wait-for-syncthing-api" ''
              echo "Waiting for Syncthing API to complete database migration..."
              API_KEY=$(${pkgs.libxml2}/bin/xmllint --xpath 'string(configuration/gui/apikey)' ${homedir}/.config/syncthing/config.xml)

              for i in {1..900}; do  # Wait up to 15 minutes
                response=$(${pkgs.curl}/bin/curl -sf -H "X-API-Key: $API_KEY" http://127.0.0.1:8384/rest/system/config 2>&1 || true)

                # Check if response is valid JSON (migration complete)
                if echo "$response" | ${pkgs.jq}/bin/jq -e . > /dev/null 2>&1; then
                  echo "Syncthing API is ready (migration complete)"
                  exit 0
                fi

                # Show migration status if we're getting the migration message
                if echo "$response" | grep -q "Database migration in progress"; then
                  echo "Database migration still in progress... (waited $i seconds)"
                fi

                sleep 1
              done
              echo "ERROR: Syncthing API did not become available within 15 minutes"
              exit 1
            '';
            # Allow extra time for the wait loop + migration
            TimeoutStartSec = "15min";
          };
        };
  };
}
```
### Steps to reproduce

1. Be on `nixpkgs.url = "github:NixOS/nixpkgs/release-25.05"`
2. Have a syncthing service and database of non-trivial size
3. Change to `nixpkgs.url = "github:NixOS/nixpkgs/release-25.11"`, rebuild with your new flake

### Expected behaviour

I was expecting syncthing v2 in 25.11 to handle the db migration gracefully

### Screenshots

_No response_

### Relevant log output
```console
###########################################################################
# LOGS FROM A FAILING RUN BEFORE I ADDED THE ExecStartPre SCRIPT

Nov 27 01:17:19 syncboy systemd[1]: Started Syncthing service.
Nov 27 01:17:19 syncboy systemd[1]: Starting Syncthing configuration updater...
Nov 27 01:17:19 syncboy systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
Nov 27 01:17:19 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Could not connect to server
...
Nov 27 01:17:19 syncboy syncthing[136812]: 2025-11-27 01:17:19 INF syncthing v2.0.10 "Hafnium Hornet" (go1.25.4 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [noupgrade, stnoupgrade] (log.pkg=main)
Nov 27 01:17:19 syncboy syncthing[136812]: 2025-11-27 01:17:19 INF Cleaned out database file for old, dropped folder (path=folder.0001-mzn6zovf.db log.pkg=db/sqlite)
Nov 27 01:17:19 syncboy syncthing[136812]: 2025-11-27 01:17:19 INF Migrating old-style database to SQLite; this may take a while... (log.pkg=syncthing)
...
Nov 27 01:17:20 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Could not connect to server
Nov 27 01:17:21 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Could not connect to server
Nov 27 01:17:22 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Could not connect to server
Nov 27 01:17:23 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Could not connect to server
Nov 27 01:17:24 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Could not connect to server
Nov 27 01:17:24 syncboy syncthing[136812]: 2025-11-27 01:17:24 INF Starting temporary GUI/API during migration (address=127.0.0.1:8384 log.pkg=main)
Nov 27 01:17:25 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: *** Database migration in progress ***
Nov 27 01:17:25 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: 2025-11-27 01:17:19 INF syncthing v2.0.10 "Hafnium Hornet" (go1.25.4 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [noupgrade, stnoupgrade] (log.pkg=main)
Nov 27 01:17:25 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: 2025-11-27 01:17:19 INF Cleaned out database file for old, dropped folder (path=folder.0001-mzn6zovf.db log.pkg=db/sqlite)
Nov 27 01:17:25 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: 2025-11-27 01:17:19 INF Migrating old-style database to SQLite; this may take a while... (log.pkg=syncthing)
Nov 27 01:17:25 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[136829]: 2025-11-27 01:17:24 INF Starting temporary GUI/API during migration (address=127.0.0.1:8384 log.pkg=main)
Nov 27 01:17:25 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[137045]: jq: parse error: Invalid numeric literal at line 1, column 4
Nov 27 01:17:25 syncboy systemd[1]: syncthing-init.service: Main process exited, code=exited, status=5/NOTINSTALLED
Nov 27 01:17:25 syncboy systemd[1]: syncthing-init.service: Failed with result 'exit-code'.
Nov 27 01:17:25 syncboy systemd[1]: Failed to start Syncthing configuration updater.
Nov 27 01:17:25 syncboy nixos[136409]: switching to system configuration /nix/store/0mawy1hyiw2ljdl7whnpdshhcjg4kd9d-nixos-system-unnamed-lxc-proxmox-25.11.20251124.a320ce8 failed (status 4)

###########################################################################
# LOGS AFTER I ADDED ExecStartPre AND EVERYTHING WORKED:

Nov 27 03:07:32 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Waiting for Syncthing API to complete database migration...
...
Nov 27 03:07:32 syncboy syncthing[151386]: 2025-11-27 03:07:32 INF syncthing v2.0.10 "Hafnium Hornet" (go1.25.4 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [noupgrade, stnoupgrade] (log.pkg=main)
...
Nov 27 03:07:32 syncboy syncthing[151386]: 2025-11-27 03:07:32 INF Cleaned out database file for old, dropped folder (path=folder.0007-px7ahkch.db log.pkg=db/sqlite)
Nov 27 03:07:32 syncboy syncthing[151386]: 2025-11-27 03:07:32 INF Migrating old-style database to SQLite; this may take a while... (log.pkg=syncthing)
...
Nov 27 03:07:37 syncboy syncthing[151386]: 2025-11-27 03:07:37 INF Starting temporary GUI/API during migration (address=127.0.0.1:8384 log.pkg=main)
Nov 27 03:07:37 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 6 seconds)
Nov 27 03:07:38 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 7 seconds)
Nov 27 03:07:39 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 8 seconds)
Nov 27 03:07:40 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 9 seconds)
Nov 27 03:07:41 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 10 seconds)
Nov 27 03:07:42 syncboy syncthing[151386]: 2025-11-27 03:07:42 INF Still migrating folder (folder=homes files=83000 blocks=1717767 duration=10s blocksrate=171284.09767460078 filesrate=8276.198172972157 log.pkg=syncthing)
Nov 27 03:07:42 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 11 seconds)
Nov 27 03:07:43 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 12 seconds)
Nov 27 03:07:44 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 13 seconds)
Nov 27 03:07:45 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 14 seconds)
Nov 27 03:07:46 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 15 seconds)
Nov 27 03:07:47 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 16 seconds)
Nov 27 03:07:48 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 17 seconds)
Nov 27 03:07:49 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 18 seconds)
Nov 27 03:07:50 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 19 seconds)
Nov 27 03:07:51 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 20 seconds)
Nov 27 03:07:52 syncboy syncthing[151386]: 2025-11-27 03:07:52 INF Still migrating folder (folder=homes files=215000 blocks=2877159 duration=20s blocksrate=143398.0720602571 filesrate=10715.634934654385 log.pkg=syncthing)
Nov 27 03:07:52 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 21 seconds)
Nov 27 03:07:53 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 22 seconds)
Nov 27 03:07:54 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 23 seconds)
Nov 27 03:07:55 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 24 seconds)
Nov 27 03:07:56 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 25 seconds)
Nov 27 03:07:57 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 26 seconds)
Nov 27 03:07:58 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 27 seconds)
Nov 27 03:07:59 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 28 seconds)
Nov 27 03:08:00 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 29 seconds)
Nov 27 03:08:01 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 30 seconds)
Nov 27 03:08:02 syncboy syncthing[151386]: 2025-11-27 03:08:02 INF Still migrating folder (folder=homes files=467000 blocks=2877159 duration=30s blocksrate=95605.0181882885 filesrate=15517.92705718757 log.pkg=syncthing)
Nov 27 03:08:02 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 31 seconds)
Nov 27 03:08:03 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 32 seconds)
Nov 27 03:08:04 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 33 seconds)
Nov 27 03:08:05 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 34 seconds)
Nov 27 03:08:06 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 35 seconds)
Nov 27 03:08:07 syncboy syncthing[151386]: 2025-11-27 03:08:07 INF Migrated folder (folder=homes files=580235 blocks=2879820 duration=34s filesrate=16748.267173724696 log.pkg=syncthing)
Nov 27 03:08:07 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 36 seconds)
Nov 27 03:08:08 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 37 seconds)
Nov 27 03:08:09 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 38 seconds)
Nov 27 03:08:10 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 39 seconds)
Nov 27 03:08:11 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 40 seconds)
Nov 27 03:08:12 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 41 seconds)
Nov 27 03:08:13 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 42 seconds)
Nov 27 03:08:14 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 43 seconds)
Nov 27 03:08:15 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 44 seconds)
Nov 27 03:08:16 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 45 seconds)
Nov 27 03:08:17 syncboy syncthing[151386]: 2025-11-27 03:08:17 INF Still migrating folder (folder=music files=44000 blocks=1884244 duration=10s blocksrate=185549.48560100264 filesrate=4332.86632009661 log.pkg=syncthing)
Nov 27 03:08:17 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 46 seconds)
Nov 27 03:08:18 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 47 seconds)
Nov 27 03:08:19 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 48 seconds)
Nov 27 03:08:20 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 49 seconds)
Nov 27 03:08:21 syncboy syncthing[151386]: 2025-11-27 03:08:21 INF Migrated folder (folder=music files=67901 blocks=2563725 duration=14s filesrate=4787.741943336479 log.pkg=syncthing)
Nov 27 03:08:21 syncboy syncthing[151386]: 2025-11-27 03:08:21 INF Migrated folder (folder=photography files=92 blocks=1 duration=0s filesrate=18439.441966366056 log.pkg=syncthing)
Nov 27 03:08:21 syncboy syncthing[151386]: 2025-11-27 03:08:21 INF Migrated folder (folder=scans files=31 blocks=439 duration=0s filesrate=9129.838077904025 log.pkg=syncthing)
Nov 27 03:08:21 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 50 seconds)
Nov 27 03:08:22 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 51 seconds)
Nov 27 03:08:23 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 52 seconds)
Nov 27 03:08:25 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 53 seconds)
Nov 27 03:08:26 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 54 seconds)
Nov 27 03:08:27 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 55 seconds)
Nov 27 03:08:28 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 56 seconds)
Nov 27 03:08:29 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 57 seconds)
Nov 27 03:08:30 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 58 seconds)
Nov 27 03:08:30 syncboy syncthing[151386]: 2025-11-27 03:08:30 INF Migrated folder (folder=software files=126348 blocks=1040884 duration=9s filesrate=13756.898672079436 log.pkg=syncthing)
Nov 27 03:08:31 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 59 seconds)
Nov 27 03:08:32 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 60 seconds)
Nov 27 03:08:33 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 61 seconds)
Nov 27 03:08:34 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 62 seconds)
Nov 27 03:08:35 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 63 seconds)
Nov 27 03:08:36 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 64 seconds)
Nov 27 03:08:37 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 65 seconds)
Nov 27 03:08:38 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 66 seconds)
Nov 27 03:08:39 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 67 seconds)
Nov 27 03:08:40 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 68 seconds)
Nov 27 03:08:41 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 69 seconds)
Nov 27 03:08:42 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 70 seconds)
Nov 27 03:08:43 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 71 seconds)
Nov 27 03:08:43 syncboy syncthing[151386]: 2025-11-27 03:08:43 INF Still migrating folder (folder=videos files=3000 blocks=3401214 duration=12s blocksrate=269732.6343192829 filesrate=237.91443377507227 log.pkg=syncthing)
Nov 27 03:08:44 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 72 seconds)
Nov 27 03:08:45 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 73 seconds)
Nov 27 03:08:46 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 74 seconds)
Nov 27 03:08:47 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 75 seconds)
Nov 27 03:08:48 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 76 seconds)
Nov 27 03:08:49 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 77 seconds)
Nov 27 03:08:50 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 78 seconds)
Nov 27 03:08:51 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 79 seconds)
Nov 27 03:08:52 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 80 seconds)
Nov 27 03:08:53 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 81 seconds)
Nov 27 03:08:54 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 82 seconds)
Nov 27 03:08:55 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 83 seconds)
Nov 27 03:08:56 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 84 seconds)
Nov 27 03:08:57 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 85 seconds)
Nov 27 03:08:57 syncboy syncthing[151386]: 2025-11-27 03:08:57 INF Still migrating folder (folder=videos files=6000 blocks=6665446 duration=26s blocksrate=247896.27360014818 filesrate=223.14750454821612 log.pkg=syncthing)
Nov 27 03:08:58 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 86 seconds)
Nov 27 03:08:59 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 87 seconds)
Nov 27 03:09:00 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 88 seconds)
Nov 27 03:09:01 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 89 seconds)
Nov 27 03:09:02 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 90 seconds)
Nov 27 03:09:03 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 91 seconds)
Nov 27 03:09:04 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 92 seconds)
Nov 27 03:09:05 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 93 seconds)
Nov 27 03:09:06 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 94 seconds)
Nov 27 03:09:07 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 95 seconds)
Nov 27 03:09:08 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 96 seconds)
Nov 27 03:09:09 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 97 seconds)
Nov 27 03:09:10 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 98 seconds)
Nov 27 03:09:11 syncboy syncthing[151386]: 2025-11-27 03:09:11 INF Still migrating folder (folder=videos files=9000 blocks=9630439 duration=40s blocksrate=235979.82607295903 filesrate=220.5318402054809 log.pkg=syncthing)
Nov 27 03:09:11 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 99 seconds)
Nov 27 03:09:12 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 100 seconds)
Nov 27 03:09:13 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 101 seconds)
Nov 27 03:09:14 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 102 seconds)
Nov 27 03:09:15 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 103 seconds)
Nov 27 03:09:16 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 104 seconds)
Nov 27 03:09:17 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 105 seconds)
Nov 27 03:09:18 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 106 seconds)
Nov 27 03:09:19 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 107 seconds)
Nov 27 03:09:20 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 108 seconds)
Nov 27 03:09:21 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 109 seconds)
Nov 27 03:09:22 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 110 seconds)
Nov 27 03:09:23 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 111 seconds)
Nov 27 03:09:24 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 112 seconds)
Nov 27 03:09:24 syncboy syncthing[151386]: 2025-11-27 03:09:24 INF Still migrating folder (folder=videos files=18000 blocks=11937086 duration=54s blocksrate=219678.9012884 filesrate=331.25506703991243 log.pkg=syncthing)
Nov 27 03:09:25 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 113 seconds)
Nov 27 03:09:26 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 114 seconds)
Nov 27 03:09:27 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 115 seconds)
Nov 27 03:09:28 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 116 seconds)
Nov 27 03:09:29 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 117 seconds)
Nov 27 03:09:30 syncboy syncthing[151386]: 2025-11-27 03:09:30 INF Migrated folder (folder=videos files=22673 blocks=13004226 duration=1m0s filesrate=377.6720462555111 log.pkg=syncthing)
Nov 27 03:09:30 syncboy syncthing[151386]: 2025-11-27 03:09:30 INF Migrating virtual mtimes... (log.pkg=syncthing)
Nov 27 03:09:30 syncboy syncthing[151386]: 2025-11-27 03:09:30 INF Migration complete (files=797280 blocks=19489 duration=1m58s log.pkg=syncthing)
Nov 27 03:09:30 syncboy syncthing[151386]: 2025-11-27 03:09:30 INF Cleaned out database file for old, dropped folder (path=folder.0008-9g3jlfjy.db log.pkg=db/sqlite)
Nov 27 03:09:30 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 118 seconds)
Nov 27 03:09:31 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 119 seconds)
Nov 27 03:09:32 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 120 seconds)
Nov 27 03:09:33 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 121 seconds)
Nov 27 03:09:34 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 122 seconds)
Nov 27 03:09:35 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 123 seconds)
Nov 27 03:09:36 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 124 seconds)
Nov 27 03:09:37 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 125 seconds)
Nov 27 03:09:38 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Database migration still in progress... (waited 126 seconds)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Temporary GUI/API closed (address=127.0.0.1:8384 error="http: Server closed" log.pkg=main)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Calculated our device ID (device=<redacted> log.pkg=syncthing)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Overall rate limit in use (send="is unlimited" recv="is unlimited" log.pkg=connections)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF TCP listener starting (address="[::]:22000" log.pkg=connections)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Using discovery mechanism (identity="global discovery server https://discovery-lookup.syncthing.net/v2/?noannounce" log.pkg=discover)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Using discovery mechanism (identity="global discovery server https://discovery-announce-v4.syncthing.net/v2/?nolookup" log.pkg=discover)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Using discovery mechanism (identity="global discovery server https://discovery-announce-v6.syncthing.net/v2/?nolookup" log.pkg=discover)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Using discovery mechanism (identity="IPv4 local broadcast discovery on port 21027" log.pkg=discover)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Using discovery mechanism (identity="IPv6 local multicast discovery on address [ff12::8384]:21027" log.pkg=discover)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Relay listener starting (id=dynamic+https://relays.syncthing.net/endpoint log.pkg=connections)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Ready to synchronize (folder.label=Homes folder.id=homes folder.type=receiveonly log.pkg=model)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Ready to synchronize (folder.label=Music folder.id=music folder.type=receiveonly log.pkg=model)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Ready to synchronize (folder.label=Photography folder.id=photography folder.type=receiveonly log.pkg=model)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Ready to synchronize (folder.label=Scans folder.id=scans folder.type=receiveonly log.pkg=model)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Ready to synchronize (folder.label=Software folder.id=software folder.type=receiveonly log.pkg=model)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Ready to synchronize (folder.label=Videos folder.id=videos folder.type=receiveonly log.pkg=model)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF GUI and API listening (address=127.0.0.1:8384 log.pkg=api)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Access the GUI via the following URL: http://127.0.0.1:8384/ (log.pkg=api)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Loaded configuration (name=syncboy log.pkg=syncthing)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Loaded peer device configuration (device=UQWS2KM name=auxiliarypower address="[dynamic]" log.pkg=syncthing)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF failed to sufficiently increase receive buffer size (was: 208 kiB, wanted: 7168 kiB, got: 416 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF QUIC listener starting (address="[::]:22000" log.pkg=connections)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Completed initial scan (folder.label=Scans folder.id=scans folder.type=receiveonly log.pkg=model)
Nov 27 03:09:38 syncboy syncthing[151386]: 2025-11-27 03:09:38 INF Completed initial scan (folder.label=Photography folder.id=photography folder.type=receiveonly log.pkg=model)
Nov 27 03:09:39 syncboy syncthing[151386]: 2025-11-27 03:09:39 INF Measured hashing performance (perf="2096.91 MB/s" log.pkg=syncthing)
Nov 27 03:09:39 syncboy ydp85ir333n22lrxl7bdfyaxf2gmlsv4-wait-for-syncthing-api[151388]: Syncthing API is ready (migration complete)
Nov 27 03:09:39 syncboy chfjay1w67vwy083b9ks3wsp8has0z94-merge-syncthing-config[152488]: Deleting stale device: <redacted>
Nov 27 03:09:39 syncboy syncthing[151386]: 2025-11-27 03:09:39 INF GUI and API listening (address=127.0.0.1:8384 log.pkg=api)
Nov 27 03:09:39 syncboy syncthing[151386]: 2025-11-27 03:09:39 INF Access the GUI via the following URL: http://127.0.0.1:8384/ (log.pkg=api)
Nov 27 03:09:39 syncboy systemd[1]: Finished Syncthing configuration updater.
Nov 27 03:09:40 syncboy nixos[151065]: finished switching to system configuration /nix/store/scl8v6h2r5bxnwxqdlp8r32n3hafifmk-nixos-system-unnamed-lxc-proxmox-25.11.20251124.a320ce8
```
### Additional context

NOTE: My first ExecStartPre script just waited until it could successfully curl the 127.0.0.1:8384 endpoint and that fixed the "curl: (7) Failed to connect to 127.0.0.1 port 8384" errors, BUT I was still getting a "jq: parse error: Invalid numeric literal at line 1, column 4" error. The endpoint may be up during the database migration but it does not respond with valid json, so the final version of my script waits for the API to return valid JSON.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-15-pve, NixOS, 25.11 (Xantusia), 25.11.20251127.13980d3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fqgxs3a5fjn9vh1l28ppdk3jpfl3r6s6-source`

### Notify maintainers

No maintainers listed in service module.

Syncthing pkg maintainers: @jokogr @peterhoeg
Recent service contributors: @mfrw @r-ryantm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465573
