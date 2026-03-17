From: "Ludovic Ortega" <ludovic.ortega@adminafk.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/jellyseerr: rename jellyseerr module to seerr
Date: Tue, 17 Mar 2026 18:26:22 +0000
Message-ID: <500782.patch.849bac24f8d1@nixpkgs.nixlore.dev>
In-Reply-To: <500782@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782/commits/849bac24f8d11284a4e598a0c45ab1221e51baba
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paths are purposedly not changing for now.

Signed-off-by: Ludovic Ortega <ludovic.ortega@adminafk.fr>
Signed-off-by: Nicolas Dumazet <nicdumz.commits@gmail.com>
---
 .../manual/release-notes/rl-2305.section.md   |  2 +-
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/services/misc/jellyseerr.nix    | 73 ------------------
 nixos/modules/services/misc/seerr.nix         | 77 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/jellyseerr.nix                    | 18 -----
 nixos/tests/seerr.nix                         | 18 +++++
 8 files changed, 100 insertions(+), 94 deletions(-)
 delete mode 100644 nixos/modules/services/misc/jellyseerr.nix
 create mode 100644 nixos/modules/services/misc/seerr.nix
 delete mode 100644 nixos/tests/jellyseerr.nix
 create mode 100644 nixos/tests/seerr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index ac0a647e66a2..ba9a0c4d0ead 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -105,7 +105,7 @@ In addition to numerous new and updated packages, this release has the following
 
 - [vmalert](https://victoriametrics.com/), an alerting engine for VictoriaMetrics. Available as [services.vmalert.instances](#opt-services.vmalert.instances._name_.enable).
 
-- [jellyseerr](https://github.com/Fallenbagel/jellyseerr), a web-based requests manager for Jellyfin, forked from Overseerr. Available as [services.jellyseerr](#opt-services.jellyseerr.enable).
+- [jellyseerr](https://github.com/Fallenbagel/jellyseerr), a web-based requests manager for Jellyfin, forked from Overseerr. Available as `services.jellyseerr`.
 
 - [kavita](https://kavitareader.com), a self-hosted digital library. Available as [services.kavita](options.html#opt-services.kavita.enable).
 
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 44054818178c..9f5c2cc648e6 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -211,6 +211,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `geph` package's built-in GUI `geph5-client-gui` has been [removed](https://github.com/geph-official/geph5/commit/f2221fb8386312daf2cef05483ebb353ff48bdb4) by the upstream. All users who wish to continue using the GUI should install the `gephgui-wry`, which is consistent with the official release version.
 
+- `services.jellyseerr` has been renamed to `services.seerr` following the upstream changes. Service name changed accordingly.
+
 - `services.vikunja` has been updated to Vikunja [v1.0.0](https://vikunja.io/changelog/whats-new-in-vikunja-1.0.0/), which introduces multiple breaking changes.
   Notable breaking changes:
   - CORS is enabled by default. The module now sets
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 40727ab76b38..16a24430d4bc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -884,7 +884,6 @@
   ./services/misc/irkerd.nix
   ./services/misc/jackett.nix
   ./services/misc/jellyfin.nix
-  ./services/misc/jellyseerr.nix
   ./services/misc/kiwix-serve.nix
   ./services/misc/klipper.nix
   ./services/misc/languagetool.nix
@@ -950,6 +949,7 @@
   ./services/misc/rumno.nix
   ./services/misc/safeeyes.nix
   ./services/misc/sdrplay.nix
+  ./services/misc/seerr.nix
   ./services/misc/servarr/lidarr.nix
   ./services/misc/servarr/prowlarr.nix
   ./services/misc/servarr/radarr.nix
diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
deleted file mode 100644
index d475ff56fb38..000000000000
--- a/nixos/modules/services/misc/jellyseerr.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  cfg = config.services.jellyseerr;
-in
-{
-  meta.maintainers = [ lib.maintainers.camillemndn ];
-
-  options.services.jellyseerr = {
-    enable = lib.mkEnableOption "Jellyseerr, a requests manager for Jellyfin";
-    package = lib.mkPackageOption pkgs "seerr" { };
-
-    openFirewall = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = "Open port in the firewall for the Jellyseerr web interface.";
-    };
-
-    port = lib.mkOption {
-      type = lib.types.port;
-      default = 5055;
-      description = "The port which the Jellyseerr web UI should listen to.";
-    };
-
-    configDir = lib.mkOption {
-      type = lib.types.path;
-      default = "/var/lib/jellyseerr/config";
-      description = "Config data directory";
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.jellyseerr = {
-      description = "Jellyseerr, a requests manager for Jellyfin";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = {
-        PORT = toString cfg.port;
-        CONFIG_DIRECTORY = cfg.configDir;
-      };
-      serviceConfig = {
-        Type = "exec";
-        StateDirectory = "jellyseerr";
-        DynamicUser = true;
-        ExecStart = lib.getExe cfg.package;
-        Restart = "on-failure";
-        ProtectHome = true;
-        ProtectSystem = "strict";
-        PrivateTmp = true;
-        PrivateDevices = true;
-        ProtectHostname = true;
-        ProtectClock = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectKernelLogs = true;
-        ProtectControlGroups = true;
-        NoNewPrivileges = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        RemoveIPC = true;
-        PrivateMounts = true;
-      };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.port ];
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
new file mode 100644
index 000000000000..cd8f40d7158a
--- /dev/null
+++ b/nixos/modules/services/misc/seerr.nix
@@ -0,0 +1,77 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.seerr;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "jellyseerr" ] [ "services" "seerr" ])
+  ];
+
+  meta.maintainers = [ lib.maintainers.camillemndn ];
+
+  options.services.seerr = {
+    enable = lib.mkEnableOption "Seerr, a requests manager for Jellyfin";
+    package = lib.mkPackageOption pkgs "seerr" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open port in the firewall for the Seerr web interface.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5055;
+      description = "The port which the Seerr web UI should listen to.";
+    };
+
+    configDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/jellyseerr/config";
+      description = "Config data directory";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.seerr = {
+      description = "Seerr, a requests manager for Jellyfin";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = {
+        PORT = toString cfg.port;
+        CONFIG_DIRECTORY = cfg.configDir;
+      };
+      serviceConfig = {
+        Type = "exec";
+        StateDirectory = "jellyseerr";
+        DynamicUser = true;
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        ProtectHome = true;
+        ProtectSystem = "strict";
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        NoNewPrivileges = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        PrivateMounts = true;
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 638afcb5f721..b532e85a261d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -793,7 +793,6 @@ in
   isso = runTest ./isso.nix;
   jackett = runTest ./jackett.nix;
   jellyfin = runTest ./jellyfin.nix;
-  jellyseerr = runTest ./jellyseerr.nix;
   jenkins = runTest ./jenkins.nix;
   jenkins-cli = runTest ./jenkins-cli.nix;
   jibri = runTest ./jibri.nix;
@@ -1451,6 +1450,7 @@ in
   sdl3 = runTest ./sdl3.nix;
   searx = runTest ./searx.nix;
   seatd = runTest ./seatd.nix;
+  seerr = runTest ./seerr.nix;
   send = runTest ./send.nix;
   service-runner = runTest ./service-runner.nix;
   servo = runTest ./servo.nix;
diff --git a/nixos/tests/jellyseerr.nix b/nixos/tests/jellyseerr.nix
deleted file mode 100644
index 6fb0c2c9dd4b..000000000000
--- a/nixos/tests/jellyseerr.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ lib, ... }:
-{
-  name = "jellyseerr";
-  meta.maintainers = with lib.maintainers; [ matteopacini ];
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.jellyseerr.enable = true;
-    };
-
-  testScript = ''
-    machine.start()
-    machine.wait_for_unit("jellyseerr.service")
-    machine.wait_for_open_port(5055)
-    machine.succeed("curl --fail http://localhost:5055/")
-  '';
-}
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
new file mode 100644
index 000000000000..7fc2aef08219
--- /dev/null
+++ b/nixos/tests/seerr.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+{
+  name = "seerr";
+  meta.maintainers = with lib.maintainers; [ matteopacini ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.seerr.enable = true;
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("seerr.service")
+    machine.wait_for_open_port(5055)
+    machine.succeed("curl --fail http://localhost:5055/")
+  '';
+}
