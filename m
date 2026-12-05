From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libargon2: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:29:19 +0000
Message-ID: <598002.patch.a1c1d83030ba@nixpkgs.nixlore.dev>
In-Reply-To: <598002@nixpkgs.nixlore.dev>
References: <598002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598002/commits/a1c1d83030ba7a6269064737a37dee49eb5621fd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libargon2/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libargon2/package.nix b/pkgs/by-name/li/libargon2/package.nix
index b798b895b4af..4352834573aa 100644
--- a/pkgs/by-name/li/libargon2/package.nix
+++ b/pkgs/by-name/li/libargon2/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   fixDarwinDylibNames,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,14 +14,16 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "P-H-C";
     repo = "phc-winner-argon2";
-    rev = finalAttrs.version;
-    sha256 = "0p4ry9dn0mi9js0byijxdyiwx74p1nr8zj7wjpd1fjgqva4sk23i";
+    tag = finalAttrs.version;
+    hash = "sha256-cYipidr4SRfalfzIj7INl5zOo29dRr+AlilWYFvymVw=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
   ];
 
+  strictDeps = true;
+
   patches = [
     # TODO: remove when https://github.com/P-H-C/phc-winner-argon2/pull/277 is merged + released
     (fetchpatch {
@@ -46,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Key derivation function that was selected as the winner of the Password Hashing Competition in July 2015";
     longDescription = ''
@@ -66,5 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "argon2";
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "libargon2" ];
   };
 })
