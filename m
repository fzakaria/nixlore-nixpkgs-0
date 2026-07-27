From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/48] python3Packages.build: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:42:27 +0000
Message-ID: <546248.patch.25e92352058c@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/25e92352058c63fd92389a20224f47fbc62f2a8b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/build/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index a422cbfd6dd0..e000d003eea5 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -18,7 +18,7 @@
   wheel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "build";
   version = "1.5.1";
   pyproject = true;
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "build";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-vm47wuSEKfU4CjonokylTyGe62jGS/5m2dhLKhY5TPc=";
   };
 
@@ -45,8 +45,8 @@ buildPythonPackage rec {
 
   passthru.tests = {
     pytest = buildPythonPackage {
-      pname = "${pname}-pytest";
-      inherit src version;
+      pname = "${finalAttrs.pname}-pytest";
+      inherit (finalAttrs) src version;
       pyproject = false;
 
       dontBuild = true;
@@ -96,6 +96,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "build" ];
 
+  __structuredAttrs = true;
+
   meta = {
     mainProgram = "pyproject-build";
     description = "Simple, correct PEP517 package builder";
@@ -104,9 +106,9 @@ buildPythonPackage rec {
       is a simple build tool and does not perform any dependency management.
     '';
     homepage = "https://github.com/pypa/build";
-    changelog = "https://github.com/pypa/build/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/pypa/build/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.fab ];
     teams = [ lib.teams.python ];
   };
-}
+})
