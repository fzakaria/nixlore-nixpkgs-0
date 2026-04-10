From: "Hunter Wilkins" <hunter.wilkins2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/metube: init module
Date: Fri, 10 Apr 2026 22:39:42 +0000
Message-ID: <508774.patch.3a3c7da5c82b@nixpkgs.nixlore.dev>
In-Reply-To: <508774@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774/commits/3a3c7da5c82b4712b688cbee0332aaba962fae32
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  19 ++-
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/metube.nix    | 134 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/metube.nix                        |  20 +++
 5 files changed, 168 insertions(+), 7 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/metube.nix
 create mode 100644 nixos/tests/metube.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 481befe59433..234617e1be9a 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -20,6 +20,7 @@
 - The system.nix file has been added as an alternative entry point to configuration.nix (and flake.nix) that allows configuring NixOS without using `nix-channel`.
   This file must evaluate to a NixOS system derivation or an attribute set of such derivations, in which case the attribute to build has to be selected with the `--attr` option of `nixos-rebuild` or `nixos-install`.
   For example,
+
   ```nix
   # system.nix
   let
@@ -124,6 +125,10 @@
 
 - [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as `services.displayManager.dms-greeter`.
 
+- [metube](https://github.com/alexta69/metube), a self-hosted video downloader for YouTube and other sites. Available as [services.metube](#opt-services.metube.enable).
+
+- [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as [services.displayManager.dms-greeter](#opt-services.displayManager.dms-greeter.enable).
+
 - [dsearch](https://github.com/AvengeMedia/danksearch), a fast filesystem search service with fuzzy matching. Available as `programs.dsearch`.
 
 - [Rustical](https://github.com/lennart-k/rustical), a CalDav/CardDav server aiming to be simple, fast and passwordless. Available as [services.rustical](#opt-services.rustical.enable).
@@ -212,11 +217,11 @@
 - `opentrack`, `slushload`, `synthesia`, `vtfedit`, `winbox`, `wineasio`, and `yabridge` use wineWow64Packages instead of wineWowPackages as wine versions >= 11.0 have deprecated wineWowPackages. As such, the prefixes for these packages are NOT backwards compatible and need to be regenerated with potential for data loss.
 
 - []{#sec-release-26.05-incompatibilities-profiles-hardened-removed} `profiles/hardened` has been removed, because:
-   - It lacks a consistent and transparent baseline or standard,
-   - It may introduce unexpected breakage or degrade performance without clear benefit,
-   - It is difficult to manage user expectations, especially since the implications of enabling it are not always obvious,
-   - and as multiple contributors have noted, it is often more of a “grab bag” of settings than a cohesive security policy.
-   - See [NixOS Hardening](https://wiki.nixos.org/wiki/NixOS_Hardening) wiki page for hardening options.
+  - It lacks a consistent and transparent baseline or standard,
+  - It may introduce unexpected breakage or degrade performance without clear benefit,
+  - It is difficult to manage user expectations, especially since the implications of enabling it are not always obvious,
+  - and as multiple contributors have noted, it is often more of a “grab bag” of settings than a cohesive security policy.
+  - See [NixOS Hardening](https://wiki.nixos.org/wiki/NixOS_Hardening) wiki page for hardening options.
 
 - `services.crabfit` was removed because its upstream packages are unmaintained and insecure.
 
@@ -443,10 +448,10 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 - `security.acme` now defaults to a dynamic renewal duration, if
   [security.acme.defaults.validMinDays](#opt-security.acme.defaults.validMinDays)
   remains unset. This accommodates certificates with different ACME profile:
-    - For certificates with a total validity at or above 10 days renewal will happen
+  - For certificates with a total validity at or above 10 days renewal will happen
       after two thirds of the lifetime has passed (e.g. a certificate valid for 90
       days renews once the validity falls below 30 days)
-    - For shortlived certificates with a total validity below 10 days renewal
+  - For shortlived certificates with a total validity below 10 days renewal
       will happen after half of the total lifetime has passed
 
 - The module for the Dovecot IMAP server, [services.dovecot2](#opt-services.dovecot2.enable), now uses RFC-42-style settings, exposing a structured interface to write the configuration file.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 83614f2bc31c..7c1c400b2cd5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1814,6 +1814,7 @@
   ./services/web-apps/mediagoblin.nix
   ./services/web-apps/mediawiki.nix
   ./services/web-apps/meme-bingo-web.nix
+  ./services/web-apps/metube.nix
   ./services/web-apps/microbin.nix
   ./services/web-apps/miniflux.nix
   ./services/web-apps/misskey.nix
diff --git a/nixos/modules/services/web-apps/metube.nix b/nixos/modules/services/web-apps/metube.nix
new file mode 100644
index 000000000000..7e44cbf664b6
--- /dev/null
+++ b/nixos/modules/services/web-apps/metube.nix
@@ -0,0 +1,134 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.metube;
+in
+{
+  meta.maintainers = with lib.maintainers; [ hunterwilkins2 ];
+
+  options = {
+    services.metube = {
+      enable = lib.mkEnableOption "MeTube, self-hosted video downloader";
+
+      package = lib.mkPackageOption pkgs "metube" { };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "metube";
+        description = "User which will own the downloaded files";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "metube";
+        description = "Group with will own the downloaded files";
+      };
+
+      openPorts = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open the web ui port in the firewall";
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule { freeformType = with lib.types; attrsOf str; };
+        default = { };
+        example = {
+          PORT = "8081";
+          MAX_CONCURRENT_DOWNLOADS = 5;
+          DOWNLOAD_DIR = "/home/<user>/Downloads";
+          OUTPUT_TEMPLATE = "%(title)s.%(ext)s";
+          DEFAULT_THEME = "dark";
+        };
+        description = ''
+          Additional configuration for MeTube, see
+          <https://github.com/alexta69/metube/tree/master?tab=readme-ov-file#%EF%B8%8F-configuration-via-environment-variables>
+          for supported values. `DOWNLOAD_DIR` is required.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.settings.DOWNLOAD_DIR != "";
+        message = "services.metube.settings.DOWNLOAD_DIR must be set";
+      }
+    ];
+
+    services.metube.settings = {
+      PORT = lib.mkDefault "8081";
+      STATE_DIR = "/var/lib/metube";
+      TEMP_DIR = "/tmp";
+    };
+
+    systemd.tmpfiles.rules = [
+      "d ${cfg.settings.DOWNLOAD_DIR} 0755 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    users.users = lib.optionalAttrs (cfg.user == "metube") {
+      metube = {
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = lib.optionalAttrs (cfg.group == "metube") {
+      metube = { };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openPorts [ (lib.toInt cfg.settings.PORT) ];
+
+    systemd.services.metube = {
+      description = "MeTube";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = cfg.settings;
+      serviceConfig = {
+        Type = "simple";
+        StateDirectory = "metube";
+        StateDirectoryMode = "750";
+        ReadWritePaths = [ cfg.settings.DOWNLOAD_DIR ];
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/metube";
+        Restart = "on-failure";
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false;
+        MountAPIVFS = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = 022;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2dc5f2ebec77..2b2349a32618 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1138,6 +1138,7 @@ in
   mesh-llm = runTest ./mesh-llm.nix;
   meshtasticd = runTest ./networking/meshtasticd.nix;
   metabase = runTest ./metabase.nix;
+  metube = runTest ./metube.nix;
   mihomo = runTest ./mihomo.nix;
   mimir = runTest ./mimir.nix;
   mindustry = runTest ./mindustry.nix;
diff --git a/nixos/tests/metube.nix b/nixos/tests/metube.nix
new file mode 100644
index 000000000000..ce5079e6af59
--- /dev/null
+++ b/nixos/tests/metube.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+
+{
+  name = "metube";
+  meta.maintainers = with lib.maintainers; [ hunterwilkins2 ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.metube.enable = true;
+      services.metube.settings.DOWNLOAD_DIR = "/downloads";
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("metube.service")
+    machine.wait_for_open_port(8081)
+    machine.succeed("curl --fail http://localhost:8081/")
+  '';
+}
