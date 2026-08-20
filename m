From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpu-x: modernize
Date: Thu, 20 Aug 2026 03:11:36 +0000
Message-ID: <554570.patch.ac0aa4d02d79@nixpkgs.nixlore.dev>
In-Reply-To: <554570@nixpkgs.nixlore.dev>
References: <554570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554570/commits/ac0aa4d02d791bfe8c026f94faa7de82cce4715f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cp/cpu-x/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cp/cpu-x/package.nix b/pkgs/by-name/cp/cpu-x/package.nix
index 70889d8a0758..d2d0a4a051f8 100644
--- a/pkgs/by-name/cp/cpu-x/package.nix
+++ b/pkgs/by-name/cp/cpu-x/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  testers,
   stdenv,
   fetchFromGitHub,
   cmake,
@@ -29,12 +28,16 @@
   at-spi2-core,
   libxtst,
   gtkmm3,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpu-x";
   version = "5.4.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "TheTumultuousUnicornOfDarkness";
     repo = "CPU-X";
@@ -88,11 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  passthru = {
-    tests = {
-      version = testers.testVersion { package = finalAttrs.finalPackage; };
-    };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Free software that gathers information on CPU, motherboard and more";
