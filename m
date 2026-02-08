From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] systemd: drop 0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
Date: Sun, 08 Feb 2026 22:20:58 +0000
Message-ID: <488508.patch.4f2d03b91ad3@nixpkgs.nixlore.dev>
In-Reply-To: <488508@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508/commits/4f2d03b91ad366ecbffda485dea644369a0bb622
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead set this variable via CFLAGS.
---
 ...ecute-scripts-in-etc-systemd-system-.patch | 22 -------------------
 pkgs/os-specific/linux/systemd/default.nix    |  8 +++++--
 2 files changed, 6 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch

diff --git a/pkgs/os-specific/linux/systemd/0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch b/pkgs/os-specific/linux/systemd/0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
deleted file mode 100644
index 5da56ce4be17..000000000000
--- a/pkgs/os-specific/linux/systemd/0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nikolay Amiantov <ab@fmap.me>
-Date: Thu, 25 Jul 2019 20:46:58 +0300
-Subject: [PATCH] systemd-sleep: execute scripts in /etc/systemd/system-sleep
-
-This is needed for NixOS to use such scripts as systemd directory is immutable.
----
- src/sleep/sleep.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/sleep/sleep.c b/src/sleep/sleep.c
-index 43aaede5b0..a8e5a75e39 100644
---- a/src/sleep/sleep.c
-+++ b/src/sleep/sleep.c
-@@ -248,6 +248,7 @@ static int execute(
-         };
-         static const char* const dirs[] = {
-                 SYSTEM_SLEEP_PATH,
-+                "/etc/systemd/system-sleep",
-                 NULL
-         };
- 
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 67c27eee878c..ba15848016da 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -240,7 +240,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./0002-Don-t-try-to-unmount-nix-or-nix-store.patch
     ./0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
     ./0009-add-rootprefix-to-lookup-dir-paths.patch
-    ./0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
     ./0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
     ./0013-inherit-systemd-environment-when-calling-generators.patch
     ./0014-core-don-t-taint-on-unmerged-usr.patch
@@ -707,7 +706,8 @@ stdenv.mkDerivation (finalAttrs: {
   postConfigure = ''
     substituteInPlace config.h \
       --replace-fail "SYSTEMD_BINARY_PATH" "_SYSTEMD_BINARY_PATH" \
-      --replace-fail "SYSTEM_SHUTDOWN_PATH" "_SYSTEM_SHUTDOWN_PATH"
+      --replace-fail "SYSTEM_SHUTDOWN_PATH" "_SYSTEM_SHUTDOWN_PATH" \
+      --replace-fail "SYSTEM_SLEEP_PATH" "_SYSTEM_SLEEP_PATH"
   '';
 
   env.NIX_CFLAGS_COMPILE = toString [
@@ -717,6 +717,10 @@ stdenv.mkDerivation (finalAttrs: {
     # This path is not exposed via meson
     "-USYSTEM_SHUTDOWN_PATH"
     "-DSYSTEM_SHUTDOWN_PATH=\"/etc/systemd/system-shutdown\""
+
+    # This path is not exposed via meson
+    "-USYSTEM_SLEEP_PATH"
+    "-DSYSTEM_SLEEP_PATH=\"/etc/systemd/system-sleep\""
   ];
 
   doCheck = false;
