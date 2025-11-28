From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "mesa: fix build for musl"
Date: Fri, 28 Nov 2025 19:47:49 +0000
Message-ID: <466036.patch.93f88e6945c1@nixpkgs.nixlore.dev>
In-Reply-To: <466036@nixpkgs.nixlore.dev>
References: <466036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466036/commits/93f88e6945c12766dba45c523d0300148ed96700
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cbe068324d8d11a366fb03a9697c41f392e3fd9d.
---
 pkgs/development/libraries/mesa/default.nix |  3 +-
 pkgs/development/libraries/mesa/musl.patch  | 39 ---------------------
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/libraries/mesa/musl.patch

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 31b284c3cc49..776b5fb36531 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -150,7 +150,6 @@ stdenv.mkDerivation {
 
   patches = [
     ./opencl.patch
-    ./musl.patch
   ];
 
   postPatch = ''
@@ -325,7 +324,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals needNativeCLC [
     # `or null` to not break eval with `attribute missing` on darwin to linux cross
-    (buildPackages.mesa.cross_tools or null)
+    (buildPackages.mesa.cross_tools err null)
   ];
 
   disallowedRequisites = lib.optional (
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
