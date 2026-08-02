From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dispatcharr: init module
Date: Sun, 02 Aug 2026 19:35:42 +0000
Message-ID: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
In-Reply-To: <548530@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530/commits/9e7704c023fe6a43629abc7c468da7a36c4ffe25
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a minimal NixOS module that provisions PostgreSQL and Redis, runs
migrations and collectstatic, and starts the Dispatcharr web UI (Daphne)
plus Celery worker and beat.

A small settings shim is loaded at runtime so mutable paths (static,
media, backups, plugins) live under the configured state directory
instead of the read-only Nix store.

Includes a NixOS VM test that enables the module and verifies the web
UI responds.

Assisted-by: Sisyphus (OhMyOpenCode / Kimi K2.7-code)
---
 nixos/doc/manual/redirects.json               |   9 +
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/dispatcharr.md  |  33 +++
 .../modules/services/web-apps/dispatcharr.nix | 276 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/dispatcharr.nix                   |  27 ++
 pkgs/by-name/di/dispatcharr/package.nix       |  75 +++--
 8 files changed, 392 insertions(+), 32 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/dispatcharr.md
 create mode 100644 nixos/modules/services/web-apps/dispatcharr.nix
 create mode 100644 nixos/tests/dispatcharr.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index d1c6fb11e098..aecd298b0be4 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1643,6 +1643,15 @@
   "module-services-emacs-man-pages": [
     "index.html#module-services-emacs-man-pages"
   ],
+  "module-services-dispatcharr": [
+    "index.html#module-services-dispatcharr"
+  ],
+  "module-services-dispatcharr-basic-usage": [
+    "index.html#module-services-dispatcharr-basic-usage"
+  ],
+  "module-services-dispatcharr-reverse-proxy": [
+    "index.html#module-services-dispatcharr-reverse-proxy"
+  ],
   "module-services-ente": [
     "index.html#module-services-ente"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 9aeec853c539..31d48cbc2ca1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -26,6 +26,8 @@
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
+- [Dispatcharr](https://github.com/Dispatcharr/Dispatcharr), an IPTV stream, M3U/EPG, and HDHomeRun management companion. Available as [services.dispatcharr](#opt-services.dispatcharr.enable).
+
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
 
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d02c711b11bd..d05ca9cd2735 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1664,6 +1664,7 @@
   ./services/web-apps/dependency-track.nix
   ./services/web-apps/dex.nix
   ./services/web-apps/discourse.nix
+  ./services/web-apps/dispatcharr.nix
   ./services/web-apps/documize.nix
   ./services/web-apps/docuseal.nix
   ./services/web-apps/dokuwiki.nix
diff --git a/nixos/modules/services/web-apps/dispatcharr.md b/nixos/modules/services/web-apps/dispatcharr.md
new file mode 100644
index 000000000000..a3eb7b76d814
--- /dev/null
+++ b/nixos/modules/services/web-apps/dispatcharr.md
@@ -0,0 +1,33 @@
+# Dispatcharr {#module-services-dispatcharr}
+
+Dispatcharr is a web-based IPTV stream, M3U/EPG, and HDHomeRun management companion.
+
+## Basic usage {#module-services-dispatcharr-basic-usage}
+
+A minimal working configuration looks like this:
+
+```nix
+{ pkgs, ... }:
+{
+  services.dispatcharr = {
+    enable = true;
+    secretKeyFile = "/run/secrets/dispatcharr-secret-key";
+  };
+
+  # Create the secret file before the service starts. In a real deployment you
+  # would use a secret management tool such as sops-nix or agenix.
+  systemd.services.dispatcharr-migrations.serviceConfig.EnvironmentFile =
+    pkgs.writeText "dispatcharr-secret-key" ''
+      DJANGO_SECRET_KEY=change-me-to-a-long-random-string
+    '';
+}
+```
+
+The module automatically provisions a local PostgreSQL database and a local
+Redis server for Dispatcharr.
+
+## Reverse proxy {#module-services-dispatcharr-reverse-proxy}
+
+The module does not serve static files itself. In production, place Dispatcharr
+behind a reverse proxy such as nginx and serve the static files collected under
+`''${config.services.dispatcharr.dataDir}/static/` from the `/static/` path.
diff --git a/nixos/modules/services/web-apps/dispatcharr.nix b/nixos/modules/services/web-apps/dispatcharr.nix
new file mode 100644
index 000000000000..2d483fb439df
--- /dev/null
+++ b/nixos/modules/services/web-apps/dispatcharr.nix
@@ -0,0 +1,276 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.dispatcharr;
+
+  python = cfg.package.python;
+  pythonSitePackages = python.sitePackages;
+
+  # Dispatcharr hard-codes BASE_DIR to the read-only site-packages directory in
+  # its upstream settings.py, which breaks static/media/backup paths at runtime.
+  # Load a tiny shim after the upstream settings so all mutable paths live under
+  # the NixOS state directory.
+  nixosSettingsFile = pkgs.writeTextFile {
+    name = "dispatcharr-nixos-settings.py";
+    text = ''
+      from dispatcharr.settings import *
+      import os
+      from pathlib import Path
+
+      BASE_DIR = Path(os.environ.get("DISPATCHARR_STATE_DIRECTORY", "${cfg.dataDir}"))
+      STATIC_ROOT = BASE_DIR / "static"
+      MEDIA_ROOT = BASE_DIR / "media"
+      BACKUP_ROOT = BASE_DIR / "backups"
+      DATA_DIR = os.environ.get("DISPATCHARR_DATA_DIRECTORY", str(BASE_DIR / "data"))
+      BACKUP_DATA_DIRS = [
+          os.path.join(DATA_DIR, "logos"),
+          os.path.join(DATA_DIR, "uploads"),
+          os.path.join(DATA_DIR, "plugins"),
+      ]
+    '';
+  };
+
+  nixosSettingsPackage = pkgs.runCommand "dispatcharr-nixos-settings" { } ''
+    install -Dm644 ${nixosSettingsFile} $out/${pythonSitePackages}/dispatcharr_nixos_settings.py
+  '';
+
+  pythonPath = lib.concatStringsSep ":" [
+    cfg.package.pythonPath
+    "${nixosSettingsPackage}/${pythonSitePackages}"
+  ];
+
+  envVars = {
+    DJANGO_SETTINGS_MODULE = "dispatcharr_nixos_settings";
+    PYTHONPATH = lib.concatStringsSep ":" [
+      pythonPath
+      "${cfg.package}/${cfg.package.python.sitePackages}"
+    ];
+    DISPATCHARR_STATE_DIRECTORY = cfg.dataDir;
+    DISPATCHARR_DATA_DIRECTORY = "${cfg.dataDir}/data";
+    DISPATCHARR_PLUGINS_DIR = "${cfg.dataDir}/data/plugins";
+    # Redis settings are read from environment variables by upstream.
+    REDIS_HOST = "localhost";
+    REDIS_PORT = toString config.services.redis.servers.dispatcharr.port;
+    REDIS_DB = "0";
+    # PostgreSQL settings are read from environment variables by upstream.
+    DB_ENGINE = "postgresql";
+    POSTGRES_DB = "dispatcharr";
+    POSTGRES_USER = "dispatcharr";
+    POSTGRES_HOST = "/run/postgresql";
+    POSTGRES_PORT = "5432";
+  };
+
+  manage = "${cfg.package}/bin/dispatcharr-manage";
+in
+{
+  options.services.dispatcharr = {
+    enable = lib.mkEnableOption "Dispatcharr, an IPTV stream management companion";
+
+    package = lib.mkPackageOption pkgs "dispatcharr" { };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/dispatcharr";
+      description = "Directory where Dispatcharr stores mutable data.";
+    };
+
+    secretKeyFile = lib.mkOption {
+      type = lib.types.path;
+      example = "/run/secrets/dispatcharr-secret-key";
+      description = ''
+        Path to a file containing the Django secret key.
+
+        This file is loaded as a systemd EnvironmentFile and should contain a
+        single line of the form `DJANGO_SECRET_KEY=your-secret-key`.
+      '';
+    };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "Address the Dispatcharr web interface will listen on.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8000;
+      description = "Port the Dispatcharr web interface will listen on.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open ports in the firewall for the Dispatcharr web interface.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.secretKeyFile != null;
+        message = "services.dispatcharr.secretKeyFile must be set.";
+      }
+    ];
+
+    services.postgresql = {
+      enable = true;
+      ensureDatabases = [ "dispatcharr" ];
+      ensureUsers = [
+        {
+          name = "dispatcharr";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    services.redis.servers.dispatcharr = {
+      enable = true;
+      bind = "127.0.0.1";
+      port = 6379;
+    };
+
+    systemd.tmpfiles.settings."10-dispatcharr".${cfg.dataDir} = {
+      d = {
+        user = "dispatcharr";
+        group = "dispatcharr";
+        mode = "0750";
+      };
+    };
+
+    systemd.services.dispatcharr-migrations = {
+      description = "Dispatcharr database migrations";
+      wantedBy = [ "dispatcharr.target" ];
+      after = [
+        "network-online.target"
+        "postgresql.service"
+        "redis-dispatcharr.service"
+      ];
+      requires = [
+        "postgresql.service"
+        "redis-dispatcharr.service"
+      ];
+      environment = envVars;
+      serviceConfig = {
+        Type = "oneshot";
+        User = "dispatcharr";
+        Group = "dispatcharr";
+        EnvironmentFile = cfg.secretKeyFile;
+        StateDirectory = "dispatcharr";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = manage + " migrate --no-input";
+      };
+    };
+
+    systemd.services.dispatcharr-collectstatic = {
+      description = "Dispatcharr collectstatic";
+      wantedBy = [ "dispatcharr.target" ];
+      after = [ "dispatcharr-migrations.service" ];
+      environment = envVars;
+      serviceConfig = {
+        Type = "oneshot";
+        User = "dispatcharr";
+        Group = "dispatcharr";
+        EnvironmentFile = cfg.secretKeyFile;
+        StateDirectory = "dispatcharr";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = manage + " collectstatic --no-input";
+      };
+    };
+
+    systemd.services.dispatcharr = {
+      description = "Dispatcharr web interface";
+      wantedBy = [ "dispatcharr.target" ];
+      after = [
+        "network-online.target"
+        "dispatcharr-migrations.service"
+        "dispatcharr-collectstatic.service"
+      ];
+      environment = envVars;
+      serviceConfig = {
+        Type = "simple";
+        User = "dispatcharr";
+        Group = "dispatcharr";
+        EnvironmentFile = cfg.secretKeyFile;
+        StateDirectory = "dispatcharr";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = "${python.pkgs.daphne}/bin/daphne -b ${cfg.listenAddress} -p ${toString cfg.port} dispatcharr.asgi:application";
+        Restart = "on-failure";
+      };
+    };
+
+    systemd.services.dispatcharr-worker = {
+      description = "Dispatcharr Celery worker";
+      wantedBy = [ "dispatcharr.target" ];
+      after = [
+        "network-online.target"
+        "dispatcharr-migrations.service"
+        "dispatcharr.service"
+      ];
+      environment = envVars;
+      serviceConfig = {
+        Type = "simple";
+        User = "dispatcharr";
+        Group = "dispatcharr";
+        EnvironmentFile = cfg.secretKeyFile;
+        StateDirectory = "dispatcharr";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = "${python.pkgs.celery}/bin/celery -A dispatcharr worker --loglevel=info";
+        Restart = "on-failure";
+      };
+    };
+
+    systemd.services.dispatcharr-beat = {
+      description = "Dispatcharr Celery beat scheduler";
+      wantedBy = [ "dispatcharr.target" ];
+      after = [
+        "network-online.target"
+        "dispatcharr-migrations.service"
+        "dispatcharr.service"
+      ];
+      environment = envVars;
+      serviceConfig = {
+        Type = "simple";
+        User = "dispatcharr";
+        Group = "dispatcharr";
+        EnvironmentFile = cfg.secretKeyFile;
+        StateDirectory = "dispatcharr";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = "${python.pkgs.celery}/bin/celery -A dispatcharr beat --loglevel=info --scheduler django_celery_beat.schedulers:DatabaseScheduler";
+        Restart = "on-failure";
+      };
+    };
+
+    systemd.targets.dispatcharr = {
+      description = "Target for all Dispatcharr services";
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    users.users.dispatcharr = {
+      isSystemUser = true;
+      group = "dispatcharr";
+      home = cfg.dataDir;
+    };
+    users.groups.dispatcharr = { };
+  };
+
+  meta = {
+    doc = ./dispatcharr.md;
+    maintainers = with lib.maintainers; [ staticdev ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9eac63329dff..9c11ee24a5e6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -491,6 +491,7 @@ in
     imports = [ ./discourse.nix ];
     _module.args.package = pkgs.discourseAllPlugins;
   };
+  dispatcharr = runTest ./dispatcharr.nix;
   dnscrypt-proxy = runTestOn [ "x86_64-linux" ] ./dnscrypt-proxy.nix;
   dnsdist = import ./dnsdist.nix { inherit pkgs runTest; };
   doas = runTest ./doas.nix;
diff --git a/nixos/tests/dispatcharr.nix b/nixos/tests/dispatcharr.nix
new file mode 100644
index 000000000000..55c21b8c64db
--- /dev/null
+++ b/nixos/tests/dispatcharr.nix
@@ -0,0 +1,27 @@
+{ lib, pkgs, ... }:
+{
+  name = "dispatcharr";
+
+  meta = {
+    maintainers = with lib.maintainers; [ staticdev ];
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      services.dispatcharr = {
+        enable = true;
+        secretKeyFile = pkgs.writeText "dispatcharr-secret-key" ''
+          DJANGO_SECRET_KEY=django-test-secret-key-keep-it-long-and-random
+        '';
+        port = 8000;
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("dispatcharr.target")
+    machine.wait_for_open_port(8000)
+    machine.succeed("curl -sSf http://127.0.0.1:8000/ | grep -i dispatcharr")
+  '';
+}
diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
index 04288a83641d..596dae2018a9 100644
--- a/pkgs/by-name/di/dispatcharr/package.nix
+++ b/pkgs/by-name/di/dispatcharr/package.nix
@@ -7,6 +7,7 @@
   moreutils,
   nodejs,
   npmHooks,
+  nixosTests,
   python3Packages,
   ffmpeg,
   streamlink,
@@ -22,6 +23,38 @@ let
     };
   };
   pythonPackages = python.pkgs;
+
+  dependencies = with pythonPackages; [
+    celery
+    channels
+    channels-redis
+    daphne
+    django
+    django-celery-beat
+    django-cors-headers
+    django-db-geventpool
+    django-filter
+    django-redis
+    djangorestframework
+    djangorestframework-simplejwt
+    drf-spectacular
+    gevent
+    lxml
+    m3u8
+    packaging
+    pillow
+    psutil
+    psycopg
+    python-vlc
+    pytz
+    rapidfuzz
+    regex
+    requests
+    sentence-transformers
+    torch
+    tzlocal
+    yt-dlp
+  ];
 in
 
 pythonPackages.buildPythonApplication (finalAttrs: {
@@ -30,6 +63,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
+  inherit dependencies;
+
   src = fetchFromGitHub {
     owner = "Dispatcharr";
     repo = "Dispatcharr";
@@ -87,38 +122,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     hatchling
   ];
 
-  dependencies = with pythonPackages; [
-    celery
-    channels
-    channels-redis
-    daphne
-    django
-    django-celery-beat
-    django-cors-headers
-    django-db-geventpool
-    django-filter
-    django-redis
-    djangorestframework
-    djangorestframework-simplejwt
-    drf-spectacular
-    gevent
-    lxml
-    m3u8
-    packaging
-    pillow
-    psutil
-    psycopg
-    python-vlc
-    pytz
-    rapidfuzz
-    regex
-    requests
-    sentence-transformers
-    torch
-    tzlocal
-    yt-dlp
-  ];
-
   pythonRemoveDeps = [
     # streamlink and uwsgi are runtime command-line tools, not Python imports
     "streamlink"
@@ -174,6 +177,14 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "core"
   ];
 
+  passthru = {
+    inherit python;
+    pythonPath = pythonPackages.makePythonPath dependencies;
+    tests = {
+      inherit (nixosTests) dispatcharr;
+    };
+  };
+
   meta = {
     description = "IPTV stream, M3U/EPG, and HDHomeRun management companion";
     homepage = "https://github.com/Dispatcharr/Dispatcharr";
