From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] cinnamon-settings-daemon: 6.6.4 -> 6.8.2
Date: Sun, 15 Nov 2026 05:49:13 +0000
Message-ID: <588480.patch.2c2e1b8848cd@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/2c2e1b8848cd057f5986ded3e2037d9fde8785ad
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-settings-daemon/compare/6.6.4...6.8.2
---
 .../csd-backlight-helper-fix.patch            | 32 -------------------
 .../ci/cinnamon-settings-daemon/package.nix   | 14 ++------
 2 files changed, 2 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ci/cinnamon-settings-daemon/csd-backlight-helper-fix.patch

diff --git a/pkgs/by-name/ci/cinnamon-settings-daemon/csd-backlight-helper-fix.patch b/pkgs/by-name/ci/cinnamon-settings-daemon/csd-backlight-helper-fix.patch
deleted file mode 100644
index f468a5e08884..000000000000
--- a/pkgs/by-name/ci/cinnamon-settings-daemon/csd-backlight-helper-fix.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 7fa408ebd72c9f1ff7ff4e9d7f4a811465a8a41b Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
-Date: Tue, 21 Jan 2020 03:19:28 +0100
-Subject: [PATCH] fix: use an impure path to csd-backlight-helper to fix
- policy-reload bug
-
----
- plugins/power/csd-power-manager.c                             | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/plugins/power/csd-power-manager.c b/plugins/power/csd-power-manager.c
-index e80ea05..f02454e 100644
---- a/plugins/power/csd-power-manager.c
-+++ b/plugins/power/csd-power-manager.c
-@@ -2481,7 +2481,7 @@ backlight_helper_get_value (const gchar *argument, CsdPowerManager* manager,
-         gchar *endptr = NULL;
- 
-         /* get the data */
--        command = g_strdup_printf (LIBEXECDIR "/csd-backlight-helper --%s %s",
-+        command = g_strdup_printf ("/run/current-system/sw/bin/cinnamon-settings-daemon/csd-backlight-helper --%s %s",
-                                    argument,
-                                    manager->priv->backlight_helper_preference_args);
-         ret = g_spawn_command_line_sync (command,
-@@ -2571,7 +2571,7 @@ backlight_helper_set_value (const gchar *argument,
- #endif
- 
-         /* get the data */
--        command = g_strdup_printf ("pkexec " LIBEXECDIR "/csd-backlight-helper --%s %i %s",
-+        command = g_strdup_printf ("pkexec " "/run/current-system/sw/bin/cinnamon-settings-daemon/csd-backlight-helper --%s %i %s",
-                                    argument, value,
-                                    manager->priv->backlight_helper_preference_args);
-         ret = g_spawn_command_line_sync (command,
diff --git a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
index 5fa0c3a05adc..a6b126a4bbbd 100644
--- a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
+++ b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
@@ -32,19 +32,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-settings-daemon";
-  version = "6.6.4";
+  version = "6.8.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-settings-daemon";
     tag = finalAttrs.version;
-    hash = "sha256-zdrT9te/C62g1MZlILbicxaDWO+uS3iW448YBTpPz1Y=";
+    hash = "sha256-WQDJumJo0sVls5hmMSGNMh3og1uQSXRTAjSFa3uFbN8=";
   };
 
-  patches = [
-    ./csd-backlight-helper-fix.patch
-  ];
-
   buildInputs = [
     cinnamon-desktop
     colord
@@ -89,12 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${cinnamon-translations}/share/locale $out/share/locale
   '';
 
-  # So the polkit policy can reference /run/current-system/sw/bin/cinnamon-settings-daemon/csd-backlight-helper
-  postFixup = ''
-    mkdir -p $out/bin/cinnamon-settings-daemon
-    ln -s $out/libexec/csd-backlight-helper $out/bin/cinnamon-settings-daemon/csd-backlight-helper
-  '';
-
   meta = {
     homepage = "https://github.com/linuxmint/cinnamon-settings-daemon";
     description = "Settings daemon for the Cinnamon desktop";
