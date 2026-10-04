From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hydra-ad-hoc: init at 0-unstable-2026-10-04
Date: Sun, 04 Oct 2026 09:40:53 +0000
Message-ID: <570103.patch.468e0125183c@nixpkgs.nixlore.dev>
In-Reply-To: <570103@nixpkgs.nixlore.dev>
References: <570103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570103/commits/468e0125183c9843b2d49af85ba42ca66875c1b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-assisted-by: Opus 5.5
---
 .../manual/release-notes/rl-2611.section.md   |   1 +
 .../continuous-integration/hydra/default.nix  | 188 ++++++++++++++++++
 nixos/tests/hydra/common.nix                  |  13 ++
 nixos/tests/hydra/default.nix                 |  12 ++
 pkgs/by-name/hy/hydra-ad-hoc/package.nix      |  59 ++++++
 5 files changed, 273 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydra-ad-hoc/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 293f3bee0829..bee80442cdf0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -320,6 +320,7 @@
   - `services.hydra.dbi` was replaced by [services.hydra.dbUrl](#opt-services.hydra.dbUrl), which takes a `postgres://` URL instead of a DBI string.
   - `services.hydra.buildMachinesFiles` was removed. The queue runner no longer connects to build machines over SSH. Instead each build machine (including the Hydra host itself, if it should build) must enable [services.hydra-builder](#opt-services.hydra-builder.enable) and point it at [services.hydra.queueRunner.grpc](#opt-services.hydra.queueRunner.grpc.port).
   - The queue runner, evaluator and the new `hydra-ws` log streaming service are configured via `services.hydra.queueRunner.settings`, [services.hydra.evaluatorSettings](#opt-services.hydra.evaluatorSettings) and `services.hydra.ws.settings` respectively, instead of `hydra.conf`.
+  - The experimental `hydra-ad-hoc` service, which presents Hydra as a Nix daemon so that clients can submit builds directly, can be enabled with [services.hydra.adHoc.enable](#opt-services.hydra.adHoc.enable).
 
 - NetBox was updated to `>= 4.6.8`. Have a look at the breaking changes
   of the [4.6 release](https://github.com/netbox-community/netbox/releases/tag/v4.6.0),
diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index bc6c55a9f69d..b15840252cdf 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -223,6 +223,82 @@ in
         };
       };
 
+      adHoc = {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = ''
+            Whether to enable hydra-ad-hoc, an experimental service presenting Hydra
+            as one big Nix daemon. It serves the Nix daemon protocol on
+            {option}`services.hydra.adHoc.socketPath`, and derivations realised
+            through it are built by the queue runner as Hydra builds of a hidden
+            `adhoc/adhoc` jobset.
+
+            Members of the `hydra-ad-hoc` group can use the socket. Until the
+            daemon has its own access control, they are effectively trusted Nix
+            users on this machine, so grant membership as carefully as
+            {option}`nix.settings.trusted-users`.
+          '';
+        };
+
+        package = lib.mkPackageOption pkgs "hydra-ad-hoc" { };
+
+        socketPath = lib.mkOption {
+          type = lib.types.path;
+          default = "/run/hydra-ad-hoc/socket";
+          description = ''
+            Unix socket clients connect to, e.g. with
+            `nix-store --store unix:///run/hydra-ad-hoc/socket --realise ...`.
+          '';
+        };
+
+        settings = lib.mkOption {
+          description = ''
+            Settings for hydra-ad-hoc, written to {file}`/etc/hydra/ad-hoc.toml`.
+          '';
+          default = { };
+          type = lib.types.submodule {
+            options = {
+              dbUrl = lib.mkOption {
+                type = lib.types.singleLineStr;
+                default = cfg.dbUrl;
+                defaultText = lib.literalExpression "config.services.hydra.dbUrl";
+                description = "PostgreSQL database URL.";
+              };
+
+              maxDbConnections = lib.mkOption {
+                type = lib.types.ints.positive;
+                default = 4;
+                description = "Maximum number of PostgreSQL connections.";
+              };
+
+              upstreamSocket = lib.mkOption {
+                type = lib.types.path;
+                default = "/nix/var/nix/daemon-socket/socket";
+                description = ''
+                  Upstream nix-daemon socket that read operations and `.drv` uploads
+                  are proxied to.
+                '';
+              };
+
+              storeDir = lib.mkOption {
+                type = lib.types.path;
+                default = builtins.storeDir;
+                defaultText = lib.literalExpression "builtins.storeDir";
+                description = "Nix store directory.";
+              };
+
+              hydraDataDir = lib.mkOption {
+                type = lib.types.path;
+                default = baseDir;
+                defaultText = lib.literalExpression ''"${baseDir}"'';
+                description = "Hydra data directory, whose build logs are streamed to clients.";
+              };
+            };
+          };
+        };
+      };
+
       hydraURL = lib.mkOption {
         type = lib.types.str;
         description = ''
@@ -725,6 +801,15 @@ in
       isSystemUser = true;
     };
 
+    users.users.hydra-ad-hoc = lib.mkIf cfg.adHoc.enable {
+      description = "Hydra ad hoc build daemon";
+      group = "hydra";
+      isSystemUser = true;
+    };
+
+    # Clients of the ad hoc socket, deliberately separate from the `hydra` group.
+    users.groups.hydra-ad-hoc = lib.mkIf cfg.adHoc.enable { };
+
     users.users.hydra-www = {
       description = "Hydra web server";
       group = "hydra";
@@ -756,6 +841,11 @@ in
         trusted-users = [ "hydra-queue-runner" ];
       }
 
+      # hydra-ad-hoc forwards uploads and build requests on behalf of its clients.
+      (lib.mkIf cfg.adHoc.enable {
+        trusted-users = [ "hydra-ad-hoc" ];
+      })
+
       (lib.mkIf (lib.versionOlder (lib.getVersion config.nix.package.out) "2.4pre") {
         # The default (`true') slows Nix down a lot since the build farm
         # has so many GC roots.
@@ -1065,6 +1155,101 @@ in
       source = toml.generate "ws.toml" (lib.filterAttrsRecursive (_: v: v != null) cfg.ws.settings);
     };
 
+    systemd.services.hydra-ad-hoc = lib.mkIf cfg.adHoc.enable {
+      description = "Hydra ad hoc build daemon";
+      wantedBy = [ "multi-user.target" ];
+      requires = [
+        "nix-daemon.socket"
+        "hydra-ad-hoc.socket"
+      ];
+      after = [
+        "hydra-init.service"
+        "network.target"
+      ];
+      # The daemon cannot reload its configuration.
+      restartTriggers = [ config.environment.etc."hydra/ad-hoc.toml".source ];
+
+      environment.RUST_BACKTRACE = "1";
+
+      serviceConfig = {
+        Type = "notify";
+        Restart = "always";
+        RestartSec = "5s";
+        Slice = "system-hydra.slice";
+
+        ExecStart = lib.escapeShellArgs [
+          (lib.getExe cfg.adHoc.package)
+          "--socket"
+          "-"
+          "--config-path"
+          "/etc/hydra/ad-hoc.toml"
+        ];
+
+        User = "hydra-ad-hoc";
+        Group = "hydra";
+
+        ReadOnlyPaths = [
+          "/nix/"
+          "${cfg.adHoc.settings.hydraDataDir}/build-logs/"
+        ];
+        ReadWritePaths = [
+          cfg.adHoc.settings.upstreamSocket
+        ]
+        ++ lib.optionals (lib.hasInfix "%2Frun%2Fpostgresql" cfg.adHoc.settings.dbUrl) [
+          "/run/postgresql/.s.PGSQL.${toString config.services.postgresql.settings.port}"
+        ];
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0022";
+      };
+    };
+
+    # The socket's group and mode are what limit build submission to members of
+    # the `hydra-ad-hoc` group.
+    systemd.sockets.hydra-ad-hoc = lib.mkIf cfg.adHoc.enable {
+      description = "Hydra ad hoc build daemon socket";
+      wantedBy = [ "sockets.target" ];
+      socketConfig = {
+        ListenStream = cfg.adHoc.socketPath;
+        SocketUser = "hydra-ad-hoc";
+        SocketGroup = "hydra-ad-hoc";
+        SocketMode = "0660";
+        FileDescriptorName = "daemon";
+        Service = "hydra-ad-hoc.service";
+      };
+    };
+
+    environment.etc."hydra/ad-hoc.toml" = lib.mkIf cfg.adHoc.enable {
+      source = toml.generate "ad-hoc.toml" (
+        lib.filterAttrsRecursive (_: v: v != null) cfg.adHoc.settings
+      );
+    };
+
     systemd.services.hydra-evaluator = {
       wantedBy = [ "multi-user.target" ];
       requires = [ "hydra-init.service" ];
@@ -1207,6 +1392,9 @@ in
       + lib.optionalString cfg.ws.enable ''
         hydra hydra-ws hydra
       ''
+      + lib.optionalString cfg.adHoc.enable ''
+        hydra hydra-ad-hoc hydra
+      ''
     );
 
     services.postgresql.authentication = lib.optionalString haveLocalDB ''
diff --git a/nixos/tests/hydra/common.nix b/nixos/tests/hydra/common.nix
index b1d84d37c1ec..ecaa313d9542 100644
--- a/nixos/tests/hydra/common.nix
+++ b/nixos/tests/hydra/common.nix
@@ -14,6 +14,17 @@
         }
       '';
 
+      # Realised through hydra-ad-hoc, without any jobset or evaluation.
+      adHocJob = pkgs.writeText "ad-hoc.nix" ''
+        derivation {
+          name = "hello-adhoc";
+          system = "${pkgs.stdenv.hostPlatform.system}";
+          builder = "/bin/sh";
+          allowSubstitutes = false;
+          args = ["-c" "echo hello from hydra-ad-hoc > $out"];
+        }
+      '';
+
       createTrivialProject = pkgs.stdenv.mkDerivation {
         name = "create-trivial-project";
         dontUnpack = true;
@@ -29,6 +40,7 @@
     {
       virtualisation.memorySize = 2048;
       time.timeZone = "UTC";
+      environment.etc."hydra-test/ad-hoc.nix".source = adHocJob;
       environment.systemPackages = [
         createTrivialProject
         pkgs.jq
@@ -38,6 +50,7 @@
         # Hydra needs those settings to start up, so we add something not harmfull.
         hydraURL = "example.com";
         notificationSender = "example@example.com";
+        adHoc.enable = true;
         extraConfig = ''
           <email_notifications>
             build = 1
diff --git a/nixos/tests/hydra/default.nix b/nixos/tests/hydra/default.nix
index 66f43ca2b338..9bbffa34902c 100644
--- a/nixos/tests/hydra/default.nix
+++ b/nixos/tests/hydra/default.nix
@@ -50,5 +50,17 @@ in
     machine.wait_until_succeeds(
         'journalctl -eu hydra-notify.service -o cat | grep -q "sending mail notification for changed build status to hydra@localhost"'
     )
+
+    # Build a derivation through hydra-ad-hoc: the queue runner builds it as a
+    # Hydra build of the hidden adhoc/adhoc jobset.
+    machine.wait_for_unit("hydra-ad-hoc.socket")
+    drv = machine.succeed("nix-instantiate /etc/hydra-test/ad-hoc.nix").strip()
+    out = machine.succeed(
+        f"nix-store --store unix:///run/hydra-ad-hoc/socket --realise {drv}"
+    ).strip()
+    machine.succeed(f"grep -q 'hello from hydra-ad-hoc' {out}")
+    machine.succeed(
+        'curl -L -s http://localhost:3000/jobset/adhoc/adhoc -H "Accept: application/json" | jq -e .name'
+    )
   '';
 }
diff --git a/pkgs/by-name/hy/hydra-ad-hoc/package.nix b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
new file mode 100644
index 000000000000..4b145d3fca03
--- /dev/null
+++ b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  hydra,
+  pkg-config,
+  postgresql,
+  protobuf,
+  rust-jemalloc-sys,
+  nixosTests,
+  withOtel ? false,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hydra-ad-hoc";
+  inherit (hydra) version src;
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
+
+  cargoBuildFlags = [
+    "--package"
+    "hydra-ad-hoc"
+  ];
+
+  buildFeatures = lib.optional withOtel "otel";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    protobuf
+    rust-jemalloc-sys
+  ];
+
+  # The tests start their own throwaway PostgreSQL instances.
+  nativeCheckInputs = [ postgresql ];
+
+  cargoTestFlags = [
+    "--package"
+    "hydra-ad-hoc"
+  ];
+
+  passthru.tests = { inherit (nixosTests) hydra; };
+
+  meta = {
+    description = "Experimental Hydra service presenting Hydra as one big Nix daemon for ad hoc builds";
+    homepage = "https://github.com/NixOS/hydra";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "hydra-ad-hoc";
+    maintainers = with lib.maintainers; [
+      conni2461
+      das_j
+      helsinki-Jo
+      mindavi
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
