From: "Yann Hodiesne" <yann@hodiesne.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fex: 2608 -> 2612
Date: Wed, 11 Nov 2026 16:21:21 +0000
Message-ID: <586798.patch.7285a65f6649@nixpkgs.nixlore.dev>
In-Reply-To: <586798@nixpkgs.nixlore.dev>
References: <586798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586798/commits/7285a65f66493f54ecab875709245443b648686f
X-GitHub-Login: yannhodiesne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fex/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index e075fdc3336f..664952e2a3ca 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -2,7 +2,6 @@
   lib,
   llvmPackages,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   ninja,
   pkg-config,
@@ -100,13 +99,13 @@ let
 in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "fex";
-  version = "2608";
+  version = "2612";
 
   src = fetchFromGitHub {
     owner = "FEX-Emu";
     repo = "FEX";
     tag = "FEX-${finalAttrs.version}";
-    hash = "sha256-2NdkQpzqDkM/fEW8QYS05KU3JPJeLw4gliryqdOJ3vE=";
+    hash = "sha256-W89ztTxf3JE8tuzHzmSa6krheiBYoteaTgLAtexnqvw=";
 
     leaveDotGit = true;
     postFetch = ''
@@ -132,14 +131,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  patches = [
-    # CMake 4.5 rejects the DEPENDS argument to install(CODE)
-    (fetchpatch {
-      url = "https://github.com/FEX-Emu/FEX/commit/e1ae133ddd31959b9050b619714950996f21c4ac.patch";
-      hash = "sha256-CCjLsfyTeY9ZnCMnGbdQxY77JXOgXLgEJDizqscANIk=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace FEXCore/include/git_version.h.in \
       --replace-fail "@GIT_HASH_ARRAY@" "" \
