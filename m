From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnvidia-container: preserve upstream compiler flags
Date: Sat, 19 Sep 2026 09:15:13 +0000
Message-ID: <564848.patch.a2fe51450744@nixpkgs.nixlore.dev>
In-Reply-To: <564848@nixpkgs.nixlore.dev>
References: <564848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564848/commits/a2fe5145074448e694725961a09d4e88f9b3b993
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass WITH_TIRPC through NIX_CFLAGS_COMPILE instead of replacing the upstream compiler flags.
This restores -fplan9-extensions and makes the struct declaration patch unnecessary.

Assisted-by: OpenAI Codex (GPT-5.6 Sol)
---
 .../0003-nvc-fix-struct-declaration.patch     | 23 -------------------
 .../li/libnvidia-container/package.nix        | 14 +++++------
 2 files changed, 6 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/li/libnvidia-container/0003-nvc-fix-struct-declaration.patch

diff --git a/pkgs/by-name/li/libnvidia-container/0003-nvc-fix-struct-declaration.patch b/pkgs/by-name/li/libnvidia-container/0003-nvc-fix-struct-declaration.patch
deleted file mode 100644
index 2c91e471d9cc..000000000000
--- a/pkgs/by-name/li/libnvidia-container/0003-nvc-fix-struct-declaration.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Moritz Sanft <58110325+msanft@users.noreply.github.com>
-Date: Fri, 20 Dec 2024 16:38:55 +0100
-Subject: [PATCH] nvc: fix struct declaration
-
----
- src/nvcgo.c | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/src/nvcgo.c b/src/nvcgo.c
-index 2e090c9bef83e165dfb722ab27e3287407466173..643504cd485fbe4a89d5959a1adfb69ff6748576 100644
---- a/src/nvcgo.c
-+++ b/src/nvcgo.c
-@@ -33,7 +33,8 @@
- void nvcgo_program_1(struct svc_req *, register SVCXPRT *);
- 
- static struct nvcgo_ext {
--        struct nvcgo;
-+        struct rpc rpc;
-+        struct libnvcgo api;
-         bool initialized;
-         void *dl_handle;
- } global_nvcgo_context;
diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index 7586c7f236ab..734eeecac985 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -55,9 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./0002-nvc-nvidia-docker-compatible-binary-lookups.patch {
       inherit (addDriverRunpath) driverLink;
     })
-
-    # fix bogus struct declaration
-    ./0003-nvc-fix-struct-declaration.patch
   ];
 
   postPatch = ''
@@ -117,7 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   env = {
-    NIX_CFLAGS_COMPILE = toString [ "-I${lib.getInclude libtirpc}/include/tirpc" ];
+    NIX_CFLAGS_COMPILE = toString [
+      "-I${lib.getInclude libtirpc}/include/tirpc"
+      "-DWITH_TIRPC"
+    ];
     CGO_ENABLED = "1"; # Needed for cross-compilation
     GOFLAGS = "-trimpath"; # Don't include paths to Go stdlib to resulting binary
     inherit (go) GOARCH GOOS;
@@ -145,10 +145,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "WITH_LIBELF=yes"
     "prefix=$(out)"
-    # we can't use the WITH_TIRPC=yes flag that exists in the Makefile for the
-    # same reason we patch out the static library use of libtirpc so we set the
-    # define in CFLAGS
-    "CFLAGS=-DWITH_TIRPC"
+    # We can't use WITH_TIRPC=yes because we don't build static libtirpc.
+    # NIX_CFLAGS_COMPILE sets the required define instead.
   ];
 
   postInstall =
