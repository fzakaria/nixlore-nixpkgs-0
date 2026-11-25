From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/{i18n,systemd}: guard LOCALE_ARCHIVE on glibcLocales
Date: Wed, 25 Nov 2026 14:03:08 +0000
Message-ID: <593083.patch.0764ab88c3fc@nixpkgs.nixlore.dev>
In-Reply-To: <593083@nixpkgs.nixlore.dev>
References: <593083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593083/commits/0764ab88c3fc4350871b907d6adc96e06b3aaf1c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/i18n.nix         | 21 +++++++++++----------
 nixos/modules/system/boot/systemd.nix |  4 +++-
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 5b9d862db823..d4a41a890542 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -197,17 +197,18 @@ in
         lib.setPrio (-1) cfg.glibcLocales
       );
 
-    environment.sessionVariables = {
-      LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive";
-    }
-    # When imperative, leave LANG/LC_* to pam_systemd so /etc/set-environment
-    # does not override what localectl wrote to /etc/locale.conf.
-    // lib.optionalAttrs (!cfg.imperativeLocale) (
-      {
-        LANG = cfg.defaultLocale;
+    environment.sessionVariables =
+      lib.optionalAttrs (cfg.glibcLocales != null && cfg.supportedLocales != [ ]) {
+        LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive";
       }
-      // cfg.extraLocaleSettings
-    );
+      # When imperative, leave LANG/LC_* to pam_systemd so /etc/set-environment
+      # does not override what localectl wrote to /etc/locale.conf.
+      // lib.optionalAttrs (!cfg.imperativeLocale) (
+        {
+          LANG = cfg.defaultLocale;
+        }
+        // cfg.extraLocaleSettings
+      );
 
     systemd.globalEnvironment = lib.mkIf (cfg.glibcLocales != null && cfg.supportedLocales != [ ]) {
       LOCALE_ARCHIVE = "${cfg.glibcLocales}/lib/locale/locale-archive";
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 46adc2caa89c..f5497e013e04 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -764,7 +764,9 @@ in
         # systemd-ssh-generator needs sshd in PATH
         ++ lib.optional config.services.openssh.enable config.services.openssh.package
       );
-      LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive";
+      LOCALE_ARCHIVE = lib.mkIf (
+        config.i18n.glibcLocales != null
+      ) "/run/current-system/sw/lib/locale/locale-archive";
       TZDIR = "/etc/zoneinfo";
       # If SYSTEMD_UNIT_PATH ends with an empty component (":"), the usual unit load path will be appended to the contents of the variable
       SYSTEMD_UNIT_PATH = lib.mkIf (
