From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] archivebox: init at 0.9.73
Date: Mon, 25 May 2026 02:49:26 +0000
Message-ID: <523852.patch.e8b5d73f0cb6@nixpkgs.nixlore.dev>
In-Reply-To: <523852@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852/commits/e8b5d73f0cb6719a63158ca28f103d47dc7b7767
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pyrox <pyrox@pyrox.dev>
Assisted-by: Codex (gpt-6-luna)
---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/archivebox.nix  | 337 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/archivebox.nix           |  55 +++
 .../archivebox/daphne-startup-cleanup.patch   |  97 +++++
 pkgs/by-name/ar/archivebox/package.nix        | 280 +++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 -
 7 files changed, 771 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/archivebox.nix
 create mode 100644 nixos/tests/web-apps/archivebox.nix
 create mode 100644 pkgs/by-name/ar/archivebox/daphne-startup-cleanup.patch
 create mode 100644 pkgs/by-name/ar/archivebox/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 60de0e6262b4..8ada020b7655 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1695,6 +1695,7 @@
   ./services/web-apps/akkoma.nix
   ./services/web-apps/alps.nix
   ./services/web-apps/anuko-time-tracker.nix
+  ./services/web-apps/archivebox.nix
   ./services/web-apps/artalk.nix
   ./services/web-apps/atlantis.nix
   ./services/web-apps/audiobookshelf.nix
diff --git a/nixos/modules/services/web-apps/archivebox.nix b/nixos/modules/services/web-apps/archivebox.nix
new file mode 100644
index 000000000000..2a48e94f4b1e
--- /dev/null
+++ b/nixos/modules/services/web-apps/archivebox.nix
@@ -0,0 +1,337 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.archivebox;
+
+  inherit (lib)
+    literalExpression
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  # Build the final archivebox package with any user-supplied extra packages
+  finalPackage = cfg.package.override {
+    extraPackages = cfg.extraPackages;
+  };
+in
+{
+  options.services.archivebox = {
+    enable = mkEnableOption "ArchiveBox, open source self-hosted web archiving";
+
+    package = mkPackageOption pkgs "archivebox" { };
+
+    dataDir = mkOption {
+      type = types.str;
+      default = "/var/lib/archivebox";
+      description = "Directory where ArchiveBox stores its data (DATA_DIR).";
+    };
+
+    listenAddress = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = "IP address to bind the ArchiveBox server to.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8000;
+      description = "Port for the ArchiveBox server to listen on.";
+    };
+
+    extraPackages = mkOption {
+      type = types.functionTo (types.listOf types.package);
+      default = _: [ ];
+      defaultText = literalExpression "python3Packages: []";
+      example = literalExpression ''
+        python3Packages: with python3Packages; [
+          # Example: a custom abx-compatible plugin
+          my-archivebox-plugin
+        ]
+      '';
+      description = ''
+        Additional Python packages to include in the ArchiveBox environment.
+
+        This is the primary mechanism for adding
+        [abx-compatible plugins](https://github.com/ArchiveBox/abx-plugins)
+        to ArchiveBox. Plugins are Python packages that implement `abxbus` hooks
+        and are auto-discovered when importable by the ArchiveBox process.
+
+        The function receives the Python package set and must return a list of packages.
+        For example:
+        ```nix
+        services.archivebox.extraPackages = ps: with ps; [ my-plugin ];
+        ```
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf (
+          types.nullOr (
+            types.oneOf [
+              types.bool
+              types.int
+              types.str
+            ]
+          )
+        );
+        options = {
+          PUBLIC_INDEX = mkOption {
+            type = types.bool;
+            default = true;
+            description = "Allow unauthenticated access to the snapshot index.";
+          };
+          PUBLIC_SNAPSHOTS = mkOption {
+            type = types.bool;
+            default = true;
+            description = "Allow unauthenticated access to snapshot content.";
+          };
+          PUBLIC_ADD_VIEW = mkOption {
+            type = types.bool;
+            default = false;
+            description = "Allow unauthenticated users to submit new URLs for archiving.";
+          };
+          SEARCH_BACKEND_ENGINE = mkOption {
+            type = types.enum [
+              "ripgrep"
+              "sonic"
+            ];
+            default = "ripgrep";
+            description = ''
+              Full-text search backend.
+
+              - `ripgrep`: Simple grep-based search (default). No additional services required.
+              - `sonic`: A faster, dedicated search server. Also set
+                `SEARCH_BACKEND_SONIC_ENABLED = true` and provide Sonic's executable and
+                credentials. Put secrets such as `SEARCH_BACKEND_HOST_NAME` and
+                `SEARCH_BACKEND_PASSWORD` in {option}`services.archivebox.environmentFile`.
+            '';
+          };
+          SEARCH_BACKEND_SONIC_ENABLED = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Start ArchiveBox's optional Sonic search backend. Disabled by default so the
+              service does not try to install Sonic at runtime; enable it when configuring
+              `SEARCH_BACKEND_ENGINE = "sonic"` and provide the executable through the
+              service's package environment.
+            '';
+          };
+          TIMEOUT = mkOption {
+            type = types.int;
+            default = 60;
+            description = "Default timeout in seconds for individual archiving operations.";
+          };
+          CHECK_SSL_VALIDITY = mkOption {
+            type = types.bool;
+            default = true;
+            description = "Validate TLS certificates when archiving HTTPS URLs.";
+          };
+          SERVER_SECURITY_MODE = mkOption {
+            type = types.enum [
+              "safe-subdomains-fullreplay"
+              "safe-onedomain-nojsreplay"
+              "unsafe-onedomain-noadmin"
+              "danger-onedomain-fullreplay"
+            ];
+            default = "safe-subdomains-fullreplay";
+            description = ''
+              Controls how archived content is served.
+
+              - `safe-subdomains-fullreplay` (default): Archived pages are replayed on isolated
+                subdomains (`snap-*.archivebox.localhost`), providing XSS isolation.
+                Requires wildcard DNS and a reverse proxy that supports wildcard virtual hosts.
+              - `safe-onedomain-nojsreplay`: All content served under one domain with JavaScript
+                disabled in replays. Safe without wildcard DNS.
+              - `unsafe-onedomain-noadmin`: One domain, JS replay enabled, admin UI moved.
+                Only use in trusted private networks.
+              - `danger-onedomain-fullreplay`: Full replay on one domain. Not recommended.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        ArchiveBox configuration passed as environment variables to the service.
+
+        Settings use the same names as their environment variable counterparts.
+        See the [ArchiveBox configuration wiki](https://github.com/ArchiveBox/ArchiveBox/wiki/Configuration)
+        and `archivebox/config/` in the upstream source for all available options.
+
+        Secrets (`SECRET_KEY`, `ADMIN_USERNAME`, `ADMIN_PASSWORD`, etc.) should be
+        set via {option}`services.archivebox.environmentFile` instead.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Path to an environment file that provides additional variables to the ArchiveBox service.
+
+        Use this for secrets that must not appear in the Nix store, such as:
+        - `SECRET_KEY=<random string>`
+        - `ADMIN_USERNAME=admin`
+        - `ADMIN_PASSWORD=<password>`
+        - `SEARCH_BACKEND_PASSWORD=<sonic password>`
+
+        The file must contain `KEY=value` pairs, one per line.
+      '';
+    };
+
+    nginx = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Configure nginx as a reverse proxy for ArchiveBox.
+
+          When enabled, an nginx virtual host is created at
+          {option}`services.archivebox.nginx.domain` that proxies to the local
+          ArchiveBox server.
+
+          For the default `safe-subdomains-fullreplay` security mode you will also
+          need a wildcard DNS entry (`*.domain`) pointing to the same host so that
+          snapshot subdomains resolve correctly.
+        '';
+      };
+
+      domain = mkOption {
+        type = types.str;
+        default = "";
+        example = "archivebox.example.com";
+        description = ''
+          Primary domain name for the ArchiveBox nginx virtual host.
+
+          When using `safe-subdomains-fullreplay` mode, wildcard DNS
+          (`*.''${domain}`) must also resolve to this host.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.nginx.enable -> cfg.nginx.domain != "";
+        message = "services.archivebox.nginx.domain must be set when services.archivebox.nginx.enable is true";
+      }
+    ];
+
+    users.users.archivebox = {
+      isSystemUser = true;
+      group = "archivebox";
+      home = cfg.dataDir;
+      createHome = true;
+    };
+    users.groups.archivebox = { };
+
+    systemd.services.archivebox = {
+      description = "ArchiveBox self-hosted web archiving service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      environment = {
+        DATA_DIR = cfg.dataDir;
+        BIND_ADDR = "${cfg.listenAddress}:${toString cfg.port}";
+        # Upstream enables Sonic by default and may try to install it at runtime.
+        # The NixOS module defaults to ripgrep and keeps service startup offline.
+        SEARCH_BACKEND_SONIC_ENABLED = "False";
+      }
+      // builtins.listToAttrs (
+        lib.mapAttrsToList (
+          k: v:
+          lib.nameValuePair k (if builtins.isBool v then (if v then "True" else "False") else toString v)
+        ) (lib.filterAttrs (_: v: v != null) cfg.settings)
+      );
+
+      serviceConfig = {
+        User = "archivebox";
+        Group = "archivebox";
+        WorkingDirectory = cfg.dataDir;
+        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/archivebox") "archivebox";
+        StateDirectoryMode = "0750";
+
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+
+        ExecStartPre = "${lib.getExe finalPackage} init --quick";
+        ExecStart = "${lib.getExe finalPackage} server ${cfg.listenAddress}:${toString cfg.port}";
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        # Hardening options
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateIPC = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        # ArchiveBox's process metadata uses psutil to read /proc/stat when
+        # starting the server. Keep other processes hidden while exposing
+        # the system-wide proc files it needs.
+        ProcSubset = "all";
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictRealtime = true;
+        LockPersonality = true;
+        SystemCallFilter = [
+          "@system-service"
+          # abxpkg drops child installers to the service identity with
+          # setuid/setresuid, and supervisor chowns its control socket. The
+          # service has no capabilities, so these cannot gain privileges.
+          "@privileged"
+          # Chromium's V8 uses memory protection keys, and its crashpad
+          # handler attaches to the browser with ptrace.
+          "pkey_alloc"
+          "pkey_free"
+          "pkey_mprotect"
+          "ptrace"
+        ];
+        # Fail unexpected syscalls instead of killing the process with SIGSYS.
+        SystemCallErrorNumber = "EPERM";
+        SystemCallArchitectures = "native";
+
+        # Chrome-based extractors use kernel namespaces and execute writable memory;
+        # these two options must remain disabled for Chromium to function
+        MemoryDenyWriteExecute = false;
+        RestrictNamespaces = false;
+      };
+    };
+
+    services.nginx = mkIf cfg.nginx.enable {
+      enable = true;
+      virtualHosts.${cfg.nginx.domain} = {
+        locations."/" = {
+          proxyPass = "http://${cfg.listenAddress}:${toString cfg.port}";
+          proxyWebsockets = true;
+          extraConfig = ''
+            proxy_set_header Host $host;
+            proxy_set_header X-Real-IP $remote_addr;
+            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
+            proxy_set_header X-Forwarded-Proto $scheme;
+          '';
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 07b421b81806..076a72207c87 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -293,6 +293,7 @@ in
   apparmor = runTest ./apparmor;
   appliance-repart-image = runTest ./appliance-repart-image.nix;
   appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
+  archivebox = runTest ./web-apps/archivebox.nix;
   aria2 = runTest ./aria2.nix;
   armagetronad = runTest ./armagetronad.nix;
   artalk = runTest ./artalk.nix;
diff --git a/nixos/tests/web-apps/archivebox.nix b/nixos/tests/web-apps/archivebox.nix
new file mode 100644
index 000000000000..d9ab9ebf4175
--- /dev/null
+++ b/nixos/tests/web-apps/archivebox.nix
@@ -0,0 +1,55 @@
+{ lib, ... }:
+
+{
+  name = "archivebox";
+
+  nodes.machine = {
+    imports = [ ../../modules/services/web-apps/archivebox.nix ];
+
+    services.archivebox = {
+      enable = true;
+      settings = {
+        # Keep this test self-contained: it exercises the real local service,
+        # but does not attempt to fetch or archive anything from the network.
+        CHECK_SSL_VALIDITY = false;
+        SERVER_SECURITY_MODE = "safe-onedomain-nojsreplay";
+      };
+    };
+  };
+
+  testScript = ''
+    from datetime import timedelta
+
+    start_all()
+
+    def wait_for_archivebox():
+        try:
+            machine.wait_for_unit("archivebox.service", timeout=timedelta(seconds=90))
+            machine.wait_for_open_port(8000, timeout=timedelta(seconds=90))
+        except Exception:
+            machine.succeed("systemctl status archivebox.service --no-pager || true")
+            machine.succeed("journalctl -u archivebox.service -n 200 --no-pager || true")
+            machine.succeed("journalctl -k -n 100 --no-pager || true")
+            raise
+
+    wait_for_archivebox()
+
+    # ExecStartPre runs ArchiveBox's real `init --quick`, which must create
+    # the SQLite index and persistent collection directories as the service
+    # account before the HTTP server can start.
+    machine.succeed("test -s /var/lib/archivebox/index.sqlite3")
+    machine.succeed("test -d /var/lib/archivebox/archive")
+    machine.succeed("test \"$(stat -c %U:%G /var/lib/archivebox)\" = archivebox:archivebox")
+    machine.succeed("test \"$(stat -c %U:%G /var/lib/archivebox/index.sqlite3)\" = archivebox:archivebox")
+    machine.succeed("curl --fail --silent --show-error http://127.0.0.1:8000/health/ >/dev/null")
+
+    # A restart re-runs initialization against the existing collection and
+    # serves the same persistent database without prompting or losing state.
+    machine.succeed("systemctl restart archivebox.service")
+    wait_for_archivebox()
+    machine.succeed("test -s /var/lib/archivebox/index.sqlite3")
+    machine.succeed("curl --fail --silent --show-error http://127.0.0.1:8000/health/ >/dev/null")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+}
diff --git a/pkgs/by-name/ar/archivebox/daphne-startup-cleanup.patch b/pkgs/by-name/ar/archivebox/daphne-startup-cleanup.patch
new file mode 100644
index 000000000000..d27c0b50fd4d
--- /dev/null
+++ b/pkgs/by-name/ar/archivebox/daphne-startup-cleanup.patch
@@ -0,0 +1,97 @@
+diff --git a/daphne/testing.py b/daphne/testing.py
+index 40fcedd..617519d 100644
+--- a/daphne/testing.py
++++ b/daphne/testing.py
+@@ -68,11 +68,28 @@ class BaseDaphneTestingInstance:
+             self.port = self.process.port.value
+             return self
+         else:
+-            if self.process.errors.empty():
+-                raise RuntimeError("Daphne did not start up, no error caught")
+-            else:
+-                error, traceback = self.process.errors.get(False)
+-                raise RuntimeError("Daphne did not start up:\n%s" % traceback)
++            try:
++                if self.process.errors.empty():
++                    raise RuntimeError("Daphne did not start up, no error caught")
++                else:
++                    error, traceback = self.process.errors.get(False)
++                    raise RuntimeError("Daphne did not start up:\n%s" % traceback)
++            except BaseException:
++                # __exit__ is not called when __enter__ fails. Reap the server
++                # here so multiprocessing's interpreter shutdown cannot wait
++                # forever for a process that never became ready.
++                try:
++                    self.process.terminate()
++                    self.process.join(timeout=1)
++                    if self.process.is_alive():
++                        self.process.kill()
++                        self.process.join()
++                except BaseException:
++                    # Preserve the startup error; cleanup is best-effort.
++                    logging.exception(
++                        "Failed to clean up Daphne process after startup failure"
++                    )
++                raise
+ 
+     def __exit__(self, exc_type, exc_value, traceback):
+         # Shut down the process
+diff --git a/tests/test_startup_cleanup.py b/tests/test_startup_cleanup.py
+new file mode 100644
+index 0000000..905a7ff
+--- /dev/null
++++ b/tests/test_startup_cleanup.py
+@@ -0,0 +1,53 @@
++from unittest import TestCase
++from unittest.mock import Mock, call, patch
++
++from daphne.testing import BaseDaphneTestingInstance
++
++
++class TestStartupCleanup(TestCase):
++    def make_process(self):
++        process = Mock()
++        process.ready.wait.return_value = False
++        process.errors.empty.return_value = True
++        return process
++
++    def make_instance(self):
++        return BaseDaphneTestingInstance(application=lambda *_: None)
++
++    def test_process_is_terminated_after_startup_timeout(self):
++        process = self.make_process()
++        process.is_alive.return_value = False
++
++        with patch("daphne.testing.DaphneProcess", return_value=process):
++            with self.assertRaisesRegex(
++                RuntimeError, "Daphne did not start up, no error caught"
++            ):
++                self.make_instance().__enter__()
++
++        process.terminate.assert_called_once_with()
++        process.join.assert_called_once_with(timeout=1)
++        process.kill.assert_not_called()
++
++    def test_unresponsive_process_is_killed_after_startup_timeout(self):
++        process = self.make_process()
++        process.is_alive.side_effect = [True, False]
++
++        with patch("daphne.testing.DaphneProcess", return_value=process):
++            with self.assertRaisesRegex(
++                RuntimeError, "Daphne did not start up, no error caught"
++            ):
++                self.make_instance().__enter__()
++
++        process.terminate.assert_called_once_with()
++        self.assertEqual(process.join.call_args_list, [call(timeout=1), call()])
++        process.kill.assert_called_once_with()
++
++    def test_cleanup_error_does_not_replace_startup_error(self):
++        process = self.make_process()
++        process.terminate.side_effect = OSError("cleanup failed")
++
++        with patch("daphne.testing.DaphneProcess", return_value=process):
++            with self.assertRaisesRegex(
++                RuntimeError, "Daphne did not start up, no error caught"
++            ):
++                self.make_instance().__enter__()
diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
new file mode 100644
index 000000000000..0ef4c2814e7c
--- /dev/null
+++ b/pkgs/by-name/ar/archivebox/package.nix
@@ -0,0 +1,280 @@
+{
+  lib,
+  stdenv,
+  python3,
+  fetchPypi,
+  fetchFromGitHub,
+  wget,
+  git,
+  ripgrep,
+  postlight-parser,
+  readability-extractor,
+  chromium,
+  yt-dlp,
+  nodejs,
+  pnpm,
+  uv,
+  ffmpeg-headless,
+  poppler-utils,
+  gallery-dl,
+  unzip,
+  runtimeShell,
+  versionCheckHook,
+  nix-update-script,
+  # Extra Python packages to add to the archivebox environment (e.g., abx-compatible plugins)
+  extraPackages ? (_ps: [ ]),
+}:
+
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = _: super: {
+      # ArchiveBox 0.9.x requires Django >= 6.0
+      django = super.django_6;
+      # Daphne's startup-timeout tests can leave a live server for multiprocessing shutdown to join.
+      daphne = super.daphne.overridePythonAttrs (oldAttrs: {
+        patches = (oldAttrs.patches or [ ]) ++ [ ./daphne-startup-cleanup.patch ];
+      });
+      # abx-dl excludes psutil 7.2.2; align every ArchiveBox dependency path.
+      psutil = super.psutil.overridePythonAttrs (oldAttrs: rec {
+        version = "7.2.1";
+        src = fetchPypi {
+          pname = oldAttrs.pname;
+          inherit version;
+          hash = "sha256-91g67FkEhbQ8pgHdnOoNzWW9e7IdMO9N2/Tqa17RvdM=";
+        };
+        meta = oldAttrs.meta // {
+          changelog = "https://github.com/giampaolo/psutil/blob/release-${version}/HISTORY.rst";
+        };
+      });
+    };
+  };
+  pythonDependencies =
+    with python.pkgs;
+    [
+      ### Django libraries
+      setuptools
+      django
+      daphne
+      django-ninja
+      django-extensions
+      django-signal-webhooks
+      django-admin-data-views
+      django-object-actions
+      django-taggit
+      bleach
+
+      ### CLI / Logging
+      click
+      rich
+      rich-click
+      ipython
+
+      ### Host OS / System
+      supervisor
+      platformdirs
+      py-machineid
+      atomicwrites
+      browser-cookie3
+      psycopg
+      toml
+
+      ### Base types
+      pydantic
+      pydantic-settings
+      base32-crockford
+      uuid7
+
+      ### Static typing
+      django-stubs
+
+      ### API clients
+      requests
+      sonic-client
+
+      ### Parsers
+      dateparser
+      croniter
+      tzdata
+      w3lib
+
+      ### Binary / Package management
+      abxbus
+      abxpkg
+      abx-plugins
+      abx-dl
+    ]
+    ++ lib.flatten (lib.attrValues python.pkgs.abx-plugins.optional-dependencies)
+    ++ (extraPackages python.pkgs);
+in
+
+python.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "archivebox";
+  version = "0.9.73";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ArchiveBox";
+    repo = "ArchiveBox";
+    rev = "6f5d2f60a01a7ca1171d3b3ddac3310d13c47fab";
+    hash = "sha256-gzg7CTUT0tD0LwRYT1MIFPPGR5Z70mwpSYenW8QMbGk=";
+  };
+
+  build-system = with python.pkgs; [
+    pdm-backend
+  ];
+
+  # Dependencies are ordered the same way that upstream does in their pyproject.toml
+  # so that it is easier to tell if dependencies are added/removed on upgrade
+  dependencies = pythonDependencies;
+
+  optional-dependencies = {
+    ldap = with python.pkgs; [
+      python-ldap
+      django-auth-ldap
+    ];
+    debug = with python.pkgs; [
+      django-debug-toolbar
+      djdt-flamegraph
+      ipdb
+      requests-tracker
+      django-autotyping
+    ];
+  };
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  # The mercury hook needs a postlight-parser executable that reports its
+  # version (for abxpkg) and has the parser's dist/ next to it (it loads
+  # dist/mercury.js directly). Upstream's CLI prints no version, so wrap it.
+  postInstall = ''
+    mercury=$out/libexec/archivebox/postlight-parser
+    mkdir -p $mercury
+    ln -s ${postlight-parser}/lib/node_modules/@postlight/parser/dist $mercury/dist
+    cat > $mercury/postlight-parser <<EOF
+    #!${runtimeShell}
+    case "\$1" in
+      --version | -v | -V) echo "postlight-parser ${postlight-parser.version}"; exit 0 ;;
+    esac
+    exec ${lib.getExe nodejs} ${postlight-parser}/lib/node_modules/@postlight/parser/cli.js "\$@"
+    EOF
+    chmod +x $mercury/postlight-parser
+  '';
+
+  makeWrapperArgs = [
+    # ArchiveBox resolves supervisord through PATH before starting its workers.
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [
+      python.pkgs.supervisor
+      # Chrome Web Store extensions (singlefile, ublock, ...) are unpacked with unzip.
+      unzip
+      # Several JavaScript hooks look up `node` on PATH.
+      nodejs
+    ]}"
+    # PEP 723 hooks launched through abxpkg run in an isolated interpreter.
+    # Expose ArchiveBox's declared Python dependencies to those hook processes.
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "${python.pkgs.makePythonPath pythonDependencies}:${placeholder "out"}/${python.sitePackages}"
+    # abx-plugins resolves each tool through `<NAME>_BINARY` and installs
+    # anything missing at runtime. Binaries downloaded that way (Node.js,
+    # Chrome, ...) cannot run on NixOS, so point every plugin that is enabled
+    # by default at a Nix-provided binary. `--set-default` keeps them
+    # overridable from the environment / services.archivebox.settings.
+    "--set-default"
+    "NODE_BINARY"
+    "${lib.getExe nodejs}"
+    "--set-default"
+    "NPM_BINARY"
+    "${lib.getExe' nodejs "npm"}"
+    # Pure JavaScript helpers (puppeteer, defuddle, liteparse, ...) are still
+    # installed into the data directory at runtime with pnpm, and Python
+    # helpers (forum-dl, papers-dl, trafilatura, ...) with uv.
+    "--set-default"
+    "PNPM_BINARY"
+    "${lib.getExe pnpm}"
+    "--set-default"
+    "UV_BINARY"
+    "${lib.getExe uv}"
+    "--set-default"
+    "UV_PYTHON_DOWNLOADS"
+    "never"
+    "--set-default"
+    "UNZIP_BINARY"
+    "${lib.getExe unzip}"
+    "--set-default"
+    "RIPGREP_BINARY"
+    "${lib.getExe ripgrep}"
+    "--set-default"
+    "WGET_BINARY"
+    "${lib.getExe wget}"
+    "--set-default"
+    "GIT_BINARY"
+    "${lib.getExe git}"
+    "--set-default"
+    "YTDLP_BINARY"
+    "${lib.getExe yt-dlp}"
+    "--set-default"
+    "FFMPEG_BINARY"
+    "${lib.getExe ffmpeg-headless}"
+    "--set-default"
+    "GALLERYDL_BINARY"
+    "${lib.getExe gallery-dl}"
+    "--set-default"
+    "PDFTOPPM_BINARY"
+    "${lib.getExe' poppler-utils "pdftoppm"}"
+    "--set-default"
+    "READABILITY_BINARY"
+    "${lib.getExe readability-extractor}"
+    "--set-default"
+    "MERCURY_BINARY"
+    "${placeholder "out"}/libexec/archivebox/postlight-parser/postlight-parser"
+    # No Sonic server is shipped; ripgrep is the default search backend.
+    "--set-default"
+    "SEARCH_BACKEND_SONIC_ENABLED"
+    "False"
+    # LiteParse always requires tesseract and imagemagick (even with OCR off);
+    # leave it opt-in to keep the closure small.
+    "--set-default"
+    "LITEPARSE_ENABLED"
+    "False"
+  ]
+  ++ (
+    if (lib.meta.availableOn stdenv.hostPlatform chromium) then
+      [
+        "--set-default"
+        "CHROME_BINARY"
+        "${lib.getExe chromium}"
+      ]
+    else
+      [
+        "--set-default"
+        "CHROME_ENABLED"
+        "False"
+      ]
+  );
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Open source self-hosted web archiving";
+    longDescription = ''
+      ArchiveBox is a powerful, self-hosted internet archiving solution to collect, save,
+      and view websites offline. It supports multiple output formats (WARC, HTML, PDF,
+      screenshot, and more) and can be extended with plugins via the abx-plugins ecosystem.
+    '';
+    homepage = "https://archivebox.io";
+    changelog = "https://github.com/ArchiveBox/ArchiveBox/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.unix;
+    mainProgram = "archivebox";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c07cdaa64c5f..2917f75850b0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -352,7 +352,6 @@ mapAliases {
   archi = throw "'archi' has been removed, since its upstream maintainers do not want it packaged"; # Added 2025-11-18
   archipelago-minecraft = throw "archipelago-minecraft has been removed, as upstream no longer ships minecraft as a default APWorld."; # Added 2025-07-15
   ArchiSteamFarm = warnAlias "ArchiSteamFarm has been renamed to/replaced by 'archisteamfarm'" archisteamfarm; # Added 2026-01-31
-  archivebox = throw "archivebox has been removed, since the packaged version was stuck on django 3."; # Added 2025-08-01
   archiver = throw "archiver has been removed, as it has been unmaintained upstream since November 2024"; # Added 2026-01-15
   ardour_7 = throw "ardour_7 has been removed because it relies on gtk2, please use ardour instead."; # Added 2025-10-04
   arduinoOTA = warnAlias "'arduinoOTA' has been renamed to 'arduino-ota'" arduino-ota; # Added 2026-02-08
