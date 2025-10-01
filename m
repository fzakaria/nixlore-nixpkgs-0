From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/systemd: rename systemd.globalEnvironment to systemd.defaultEnvironment
Date: Wed, 01 Oct 2025 13:18:14 +0000
Message-ID: <447729.patch.b936bc2e3bd3@nixpkgs.nixlore.dev>
In-Reply-To: <447729@nixpkgs.nixlore.dev>
References: <447729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447729/commits/b936bc2e3bd31fc7cafc406ee60abe9647598627
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/i18n.nix         | 2 +-
 nixos/modules/config/locale.nix       | 2 +-
 nixos/modules/services/audio/alsa.nix | 2 +-
 nixos/modules/system/boot/systemd.nix | 5 +++--
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 1e6c35a4ea31..d3ed74792eac 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -173,7 +173,7 @@ in
     }
     // config.i18n.extraLocaleSettings;
 
-    systemd.globalEnvironment = lib.mkIf (config.i18n.supportedLocales != [ ]) {
+    systemd.defaultEnvironment = lib.mkIf (config.i18n.supportedLocales != [ ]) {
       LOCALE_ARCHIVE = "${config.i18n.glibcLocales}/lib/locale/locale-archive";
     };
 
diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
index 395a25f537be..9702e8a9757a 100644
--- a/nixos/modules/config/locale.nix
+++ b/nixos/modules/config/locale.nix
@@ -84,7 +84,7 @@ in
     services.geoclue2.enable = lib.mkIf (lcfg.provider == "geoclue2") true;
 
     # This way services are restarted when tzdata changes.
-    systemd.globalEnvironment.TZDIR = tzdir;
+    systemd.defaultEnvironment.TZDIR = tzdir;
 
     systemd.services.systemd-timedated.environment = lib.optionalAttrs (config.time.timeZone != null) {
       NIXOS_STATIC_TIMEZONE = "1";
diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 1d611844bf26..2b41707a3917 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -393,7 +393,7 @@ in
 
       # Set default PCM devices
       environment.sessionVariables = defaultDeviceVars;
-      systemd.globalEnvironment = defaultDeviceVars;
+      systemd.defaultEnvironment = defaultDeviceVars;
 
       environment.etc."asound.conf".text = cfg.config;
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 054ac751e842..6f95866ebeb2 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -376,7 +376,7 @@ in
       '';
     };
 
-    globalEnvironment = mkOption {
+    defaultEnvironment = mkOption {
       type =
         with types;
         attrsOf (
@@ -703,7 +703,7 @@ in
     };
     systemd.settings.Manager = {
       DefaultEnvironment = lib.concatStringsSep " " (
-        lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") cfg.globalEnvironment
+        lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") cfg.defaultEnvironment
       );
       ManagerEnvironment = lib.concatStringsSep " " (
         lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") cfg.managerEnvironment
@@ -837,6 +837,7 @@ in
       [ "systemd" "watchdog" "kexecTime" ]
       [ "systemd" "settings" "Manager" "KExecWatchdogSec" ]
     )
+    (lib.mkRenamedOptionModule [ "systemd" "globalEnvironment" ] [ "systemd" "defaultEnvironment" ])
     (mkRemovedOptionModule [
       "systemd"
       "enableCgroupAccounting"
