From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] systemd: drop 0003-Fix-NixOS-containers.patch
Date: Sun, 08 Feb 2026 22:20:52 +0000
Message-ID: <488508.patch.207fe325e9b0@nixpkgs.nixlore.dev>
In-Reply-To: <488508@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508/commits/207fe325e9b0ac42c44009e5d600ea227ce26ada
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is possibile because of the preparations from b9f2fa1c7dc9ae378c5bff43f45fc5c3fd149ae9
---
 .../systemd/0003-Fix-NixOS-containers.patch   | 31 -------------------
 pkgs/os-specific/linux/systemd/default.nix    |  1 -
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0003-Fix-NixOS-containers.patch

diff --git a/pkgs/os-specific/linux/systemd/0003-Fix-NixOS-containers.patch b/pkgs/os-specific/linux/systemd/0003-Fix-NixOS-containers.patch
deleted file mode 100644
index fc80edc766cf..000000000000
--- a/pkgs/os-specific/linux/systemd/0003-Fix-NixOS-containers.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Eelco Dolstra <eelco.dolstra@logicblox.com>
-Date: Wed, 16 Apr 2014 10:59:28 +0200
-Subject: [PATCH] Fix NixOS containers
-
-In NixOS containers, the init script is bind-mounted into the
-container, so checking early whether it exists will fail.
----
- src/nspawn/nspawn.c | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/src/nspawn/nspawn.c b/src/nspawn/nspawn.c
-index 84e94e845a..a0052c1c88 100644
---- a/src/nspawn/nspawn.c
-+++ b/src/nspawn/nspawn.c
-@@ -6368,6 +6368,7 @@ static int run(int argc, char *argv[]) {
-                                 goto finish;
-                         }
-                 } else {
-+#if 0
-                         _cleanup_free_ char *p = NULL;
- 
-                         if (arg_pivot_root_new)
-@@ -6387,6 +6388,7 @@ static int run(int argc, char *argv[]) {
-                                 log_error_errno(r, "Unable to determine if %s looks like it has an OS tree (i.e. whether /usr/ exists): %m", arg_directory);
-                                 goto finish;
-                         }
-+#endif
-                 }
- 
-                 if (userns_fd >= 0) {
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index f48d9f846b37..45fcef30c76f 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -238,7 +238,6 @@ stdenv.mkDerivation (finalAttrs: {
   # patches
   patches = [
     ./0002-Don-t-try-to-unmount-nix-or-nix-store.patch
-    ./0003-Fix-NixOS-containers.patch
     ./0004-Add-some-NixOS-specific-unit-directories.patch
     ./0005-Get-rid-of-a-useless-message-in-user-sessions.patch
     ./0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
