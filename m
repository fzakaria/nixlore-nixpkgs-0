From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 25.3.3 -> 25.3.4
Date: Sat, 24 Jan 2026 07:59:23 +0000
Message-ID: <483285.patch.66d1e19eeb54@nixpkgs.nixlore.dev>
In-Reply-To: <483285@nixpkgs.nixlore.dev>
References: <483285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483285/commits/66d1e19eeb548dc377146dd6d05598303b8f037f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

musl fixes got merged upstream
---
 pkgs/development/libraries/mesa/common.nix  |  4 +--
 pkgs/development/libraries/mesa/default.nix |  1 -
 pkgs/development/libraries/mesa/musl.patch  | 39 ---------------------
 3 files changed, 2 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/development/libraries/mesa/musl.patch

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index fa1b738173db..dac4f6eedfae 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.x86_64-darwin.mesa .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "25.3.3";
+  version = "25.3.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-CMZsnphyOmaU5YzAHyyahz2UrYtJknYvWX1wbx9RUmQ=";
+    hash = "sha256-4nHB47hbTzB9zo4vDdBFM6WF6u9O6MnZ10wHyG8L7WU=";
   };
 
   meta = {
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 8920f92513e4..bd4c07d70cfd 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -147,7 +147,6 @@ stdenv.mkDerivation {
 
   patches = [
     ./opencl.patch
-    ./musl.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/libraries/mesa/musl.patch b/pkgs/development/libraries/mesa/musl.patch
deleted file mode 100644
index 07f6c9c41463..000000000000
--- a/pkgs/development/libraries/mesa/musl.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 571dedac8881649cd94c59488413b835cbcf0498 Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Thu, 20 Nov 2025 23:16:47 +0100
-Subject: [PATCH] rocket: fix building for musl
-
-musl follows POSIX and provides ioctl as int ioctl(int, int, ...).
-
-Fixes: 5b829658f74 ("rocket: Initial commit of a driver for Rockchip's NPU")
-Signed-off-by: Alyssa Ross <hi@alyssa.is>
-Link: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/38561
----
- src/gallium/drivers/rocket/intercept.c | 10 ++++++++--
- 1 file changed, 8 insertions(+), 2 deletions(-)
-
-diff --git a/src/gallium/drivers/rocket/intercept.c b/src/gallium/drivers/rocket/intercept.c
-index 6ffb8647d61f5..88e55893d9520 100644
---- a/src/gallium/drivers/rocket/intercept.c
-+++ b/src/gallium/drivers/rocket/intercept.c
-@@ -294,9 +294,15 @@ handle_action(struct rknpu_action *args)
-    }
- }
- 
--typedef int (*real_ioctl_t)(int fd, unsigned long request, ...);
-+#ifdef __GLIBC__
-+typedef unsigned long ioctl_req;
-+#else
-+typedef int ioctl_req; // per POSIX
-+#endif
-+
-+typedef int (*real_ioctl_t)(int fd, ioctl_req request, ...);
- int
--ioctl(int fd, unsigned long request, ...)
-+ioctl(int fd, ioctl_req request, ...)
- {
-    int ret;
-    uint32_t output_address = 0;
--- 
-GitLab
-
