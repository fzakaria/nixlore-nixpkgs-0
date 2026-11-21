From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] squeak: move functions args into default.nix
Date: Sat, 21 Nov 2026 17:06:34 +0000
Message-ID: <591381.patch.6c0a57fe1c77@nixpkgs.nixlore.dev>
In-Reply-To: <591381@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381/commits/6c0a57fe1c77f08bcc84b8ce9ab93da380bf8317
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/squeak/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix               | 4 +---
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index fad38fd45b47..05d81f2d12e2 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  clangStdenv,
   fetchFromGitHub,
   fetchurl,
   fetchzip,
@@ -38,7 +38,7 @@ let
 
   nullableOr = o: default: if o == null then default else o;
 
-  bits = stdenv.hostPlatform.parsed.cpu.bits;
+  bits = clangStdenv.hostPlatform.parsed.cpu.bits;
 
   squeakVersion = nullableOr args.squeakVersion or null "5.3-19459";
   squeakVersionSplit = builtins.split "-" squeakVersion;
@@ -67,7 +67,7 @@ let
         "sha256-quwmhpJlb2fp0fI9b03fBxSR44j1xmHPW20wkSqTOhQ=";
   });
 in
-stdenv.mkDerivation {
+clangStdenv.mkDerivation {
   pname = "squeak";
   version = squeakVersion;
 
@@ -179,7 +179,7 @@ stdenv.mkDerivation {
       # C23 default rejects implicit declarations (e.g. close() without <unistd.h>).
       "-std=gnu17"
     ]
-    ++ (lib.optionals stdenv.cc.isClang [
+    ++ (lib.optionals clangStdenv.cc.isClang [
       # LLVM 16 turned these into errors (rightly, perhaps.)
       # Allow this package to continue to build despite this change.
       "-Wno-error=int-conversion"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..e3d3b2298669 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3772,9 +3772,7 @@ with pkgs;
     coursier = coursier.override { jre = jdk8; };
   };
 
-  squeak = callPackage ../development/compilers/squeak {
-    stdenv = clangStdenv;
-  };
+  squeak = callPackage ../development/compilers/squeak { };
 
   squirrel-sql = callPackage ../development/tools/database/squirrel-sql {
     drivers = [
