From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luanti: 5.17.0 -> 5.18.0
Date: Thu, 03 Dec 2026 07:51:07 +0000
Message-ID: <596945.patch.fe920d16c1c6@nixpkgs.nixlore.dev>
In-Reply-To: <596945@nixpkgs.nixlore.dev>
References: <596945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596945/commits/fe920d16c1c623e2e037f7687b433006e50f8a7c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/luanti-org/luanti/compare/5.17.0...5.18.0
(cherry picked from commit f41f7ecf186ee87487f2e51b5556c390359434a1)
---
 .../0000-mark-rm-for-substitution.patch       | 13 -------------
 pkgs/by-name/lu/luanti/package.nix            | 19 ++++---------------
 2 files changed, 4 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/lu/luanti/0000-mark-rm-for-substitution.patch

diff --git a/pkgs/by-name/lu/luanti/0000-mark-rm-for-substitution.patch b/pkgs/by-name/lu/luanti/0000-mark-rm-for-substitution.patch
deleted file mode 100644
index 8890dc2544a0..000000000000
--- a/pkgs/by-name/lu/luanti/0000-mark-rm-for-substitution.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/filesys.cpp b/src/filesys.cpp
-index 8881eb2ca..e02d87a9f 100644
---- a/src/filesys.cpp
-+++ b/src/filesys.cpp
-@@ -384,7 +384,7 @@ bool RecursiveDelete(const std::string &path)
- 	if (child_pid == 0) {
- 		// Child
- 		std::array<const char*, 4> argv = {
--			"rm",
-+			"@RM_COMMAND@",
- 			"-rf",
- 			path.c_str(),
- 			nullptr
diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index 5a15e4bfeedc..f31cf2d9a9f2 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -2,9 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  substitute,
   cmake,
-  coreutils,
   libpng,
   bzip2,
   curl,
@@ -23,6 +21,7 @@
   graphviz,
   libxi,
   libx11,
+  libzip,
   gmp,
   libspatialindex,
   leveldb,
@@ -43,26 +42,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luanti";
-  version = "5.17.0";
+  version = "5.18.0";
 
   src = fetchFromGitHub {
     owner = "luanti-org";
     repo = "luanti";
     tag = finalAttrs.version;
-    hash = "sha256-PieiiJTpgUK7q0WiUY2EAp72ywHkDR2Mba1DCDkvCaY=";
+    hash = "sha256-39N8CiAh8d6nmQdEaf+P8kDaasxUJFvpJfDKItQL9uw=";
   };
 
-  patches = [
-    (substitute {
-      src = ./0000-mark-rm-for-substitution.patch;
-      substitutions = [
-        "--subst-var-by"
-        "RM_COMMAND"
-        "${coreutils}/bin/rm"
-      ];
-    })
-  ];
-
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     sed -i '/pagezero_size/d;/fixup_bundle/d' src/CMakeLists.txt
   '';
@@ -99,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
     gmp
     libspatialindex
+    libzip
   ]
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform luajit) luajit
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
