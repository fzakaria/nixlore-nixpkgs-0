From: "Mike Mueller" <mike@subfocal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cgdb: Use fetchFromGitHub, plus autoreconfHook
Date: Tue, 06 Oct 2026 03:33:01 +0000
Message-ID: <570729.patch.8039baaf59b9@nixpkgs.nixlore.dev>
In-Reply-To: <570729@nixpkgs.nixlore.dev>
References: <570729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570729/commits/8039baaf59b931b280f8a345058d6a49de9fb1e2
X-GitHub-Login: mmueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* PR #570729 feedback requested fetchFromGitHub vs fetching a release
  artifact by URL only.
* Fetching the raw source archive from GitHub requires autoconf steps,
  so added those.
* Updated the gcc14.patch file because ./configure doesn't exist yet,
  need to patch the source autoconf file.
* Made the gcc14 patch conditional on cgdb version < 0.8.1 because it
  will be fixed in the next release and the patch will start failing.
---
 pkgs/by-name/cg/cgdb/gcc14.patch | 10 +++++-----
 pkgs/by-name/cg/cgdb/package.nix | 28 +++++++++++++++++++++-------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cg/cgdb/gcc14.patch b/pkgs/by-name/cg/cgdb/gcc14.patch
index 58cd8c356d6c..55517408ea58 100644
--- a/pkgs/by-name/cg/cgdb/gcc14.patch
+++ b/pkgs/by-name/cg/cgdb/gcc14.patch
@@ -1,8 +1,8 @@
-diff --git a/configure b/configure
-index c564dc1..e13c67c 100755
---- a/configure
-+++ b/configure
-@@ -6512,7 +6512,7 @@ else
+diff --git a/config/readline_check_version.m4 b/config/readline_check_version.m4
+index 01e61c2..71fccf1 100644
+--- a/config/readline_check_version.m4
++++ b/config/readline_check_version.m4
+@@ -86,7 +86,7 @@ AC_CACHE_VAL(ac_cv_rl_version,
  #include <stdlib.h>
  #include <readline/readline.h>
  
diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
index fceabe2f177a..95771708c162 100644
--- a/pkgs/by-name/cg/cgdb/package.nix
+++ b/pkgs/by-name/cg/cgdb/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  autoreconfHook,
+  fetchFromGitHub,
   flex,
   ncurses,
   readline,
@@ -12,14 +13,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "cgdb";
   version = "0.8.0";
 
-  src = fetchurl {
-    url = "https://github.com/cgdb/cgdb/releases/download/v{finalAttrs.version}/cgdb-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-DTi1JNN3JXsQa61thW2K4zBBQOHuJAhTQ+bd8bZYEfE=";
+  src = fetchFromGitHub {
+    owner = "cgdb";
+    repo = "cgdb";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-tkm4TmH4sl0ujerSdlt+jhRD6mNFsYMdqtiLh0r1BWo=";
   };
 
-  patches = [
-    ./gcc14.patch
-  ];
+  patches = lib.optional (lib.versionOlder finalAttrs.version "0.8.1") ./gcc14.patch;
 
   buildInputs = [
     ncurses
@@ -27,10 +28,23 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    autoreconfHook
     flex
     texinfo
   ];
 
+  # Use autoreconfHook to replicate the steps ./autogen.sh takes
+  autoreconfFlags = [
+    "-I config"
+    "--install"
+    "--warnings=no-portability"
+  ];
+
+  preAutoreconf = ''
+    export AUTOMAKE_FLAGS="--foreign --add-missing --copy
+    export CGDB_VERSION=${finalAttrs.version}"
+  '';
+
   strictDeps = true;
 
   meta = {
