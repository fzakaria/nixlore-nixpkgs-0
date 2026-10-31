From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gecode:_6.4.0_=E2=86=92_6.5.0?=
Date: Sat, 31 Oct 2026 22:14:00 +0000
Message-ID: <581560.patch.7cbd027677dd@nixpkgs.nixlore.dev>
In-Reply-To: <581560@nixpkgs.nixlore.dev>
References: <581560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581560/commits/7cbd027677dd0949b748d9fa6100d0a87c0ac3e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gecode/package.nix   |  4 ++--
 pkgs/by-name/mi/minizinc/package.nix | 15 +++++++++++++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/gecode/package.nix b/pkgs/by-name/ge/gecode/package.nix
index d325f2501a3f..1a0f4b3a91da 100644
--- a/pkgs/by-name/ge/gecode/package.nix
+++ b/pkgs/by-name/ge/gecode/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gecode";
-  version = "6.4.0";
+  version = "6.5.0";
 
   src = fetchFromGitHub {
     owner = "Gecode";
     repo = "gecode";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-WhMN7QC+VQfvHUV1LLaW7I7fG++/fznh1ZDUY/Q8zD8=";
+    hash = "sha256-ZUNF2mACMdrxRMFlsf4us7tSOJvfJkY/cqiTL3hd7zM=";
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/mi/minizinc/package.nix b/pkgs/by-name/mi/minizinc/package.nix
index dbba9e4c1740..ad3e243bd7dd 100644
--- a/pkgs/by-name/mi/minizinc/package.nix
+++ b/pkgs/by-name/mi/minizinc/package.nix
@@ -2,13 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   callPackage,
   jq,
   cmake,
   flex,
   bison,
   gecode,
-  mpfr,
   cbc,
   zlib,
 }:
@@ -24,6 +24,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FYXofYaAGYMIlzwQV2rP+1Sv8OYbaqH4jHzB4J4c8G4=";
   };
 
+  patches = [
+    # Compatibility with Gecode 6.5.0
+    (fetchpatch {
+      url = "https://github.com/MiniZinc/libminizinc/commit/4a84a48ac8fb31010a421a038a0cfbcac501ee1f.patch";
+      includes = [
+        "CMakeLists.txt"
+        "cmake/*"
+      ];
+      hash = "sha256-W4wkylQalL8j0eTVDimMr6hzth8zfzFzPrWvLZ4+PBo=";
+    })
+  ];
+
   nativeBuildInputs = [
     bison
     cmake
@@ -33,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gecode
-    mpfr
     cbc
     zlib
   ];
