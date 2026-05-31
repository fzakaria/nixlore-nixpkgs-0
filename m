From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.shiboken6-generator: enable strictDeps, structuredAttrs, fix cross
Date: Sun, 31 May 2026 10:39:18 +0000
Message-ID: <526288.patch.a10341b23e56@nixpkgs.nixlore.dev>
In-Reply-To: <526288@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288/commits/a10341b23e56789a7986921383056454b16ddafd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiboken6-generator/default.nix   | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
index efb0e527ae14..c7b80379377a 100644
--- a/pkgs/development/python-modules/shiboken6-generator/default.nix
+++ b/pkgs/development/python-modules/shiboken6-generator/default.nix
@@ -4,7 +4,9 @@
   llvmPackages,
   python,
   cmake,
+  ninja,
   stdenv,
+  buildPackages,
 }:
 
 let
@@ -28,8 +30,8 @@ stdenv'.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    python.pkgs.ninja
-    (python.withPackages (ps: [
+    ninja
+    (buildPackages.python3.withPackages (ps: [
       ps.packaging
       ps.setuptools
     ]))
@@ -41,6 +43,8 @@ stdenv'.mkDerivation (finalAttrs: {
     python.pkgs.qt6.qtbase
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-Dis_pyside6_superproject_build=1"
   ];
@@ -50,10 +54,12 @@ stdenv'.mkDerivation (finalAttrs: {
   postInstall = ''
     cd ../../..
     chmod +w .
-    python3 setup.py egg_info --build-type=shiboken6-generator
+    python3 setup.py egg_info --build-type=shiboken6-generator --qtpaths=${lib.getExe' buildPackages.python3.pkgs.qt6.qtbase "qtpaths"}
     cp -r shiboken6_generator.egg-info $out/${python.sitePackages}/
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Generator for the pyside6 Qt bindings - tools";
     license = with lib.licenses; [
