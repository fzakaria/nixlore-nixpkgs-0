From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openscad: add versionCheckHook
Date: Tue, 24 Feb 2026 22:24:55 +0000
Message-ID: <493813.patch.27e907633015@nixpkgs.nixlore.dev>
In-Reply-To: <493813@nixpkgs.nixlore.dev>
References: <493813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493813/commits/27e907633015940076035fa48c4260cd0cac6227
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
index 98dece2d945e..324baf21b85e 100644
--- a/pkgs/by-name/op/openscad/package.nix
+++ b/pkgs/by-name/op/openscad/package.nix
@@ -32,16 +32,17 @@
   cairo,
   openscad,
   runCommand,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openscad";
   version = "2021.01";
 
   src = fetchFromGitHub {
     owner = "openscad";
     repo = "openscad";
-    rev = "${pname}-${version}";
+    rev = "${finalAttrs.pname}-${finalAttrs.version}";
     sha256 = "sha256-2tOLqpFt5klFPxHNONnHVzBKEFWn4+ufx/MU+eYbliA=";
   };
 
@@ -119,6 +120,7 @@ stdenv.mkDerivation rec {
     libsForQt5.qmake
     libsForQt5.wrapQtAppsHook
     wrapGAppsHook3
+    versionCheckHook
   ];
 
   buildInputs = [
@@ -152,7 +154,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional spacenavSupport libspnav;
 
   qmakeFlags = [
-    "VERSION=${version}"
+    "VERSION=${finalAttrs.version}"
     "LIB3MF_INCLUDEPATH=${lib3mf.dev}/include/lib3mf/Bindings/Cpp"
     "LIB3MF_LIBPATH=${lib3mf}/lib"
   ]
@@ -168,6 +170,8 @@ stdenv.mkDerivation rec {
     make objects/parser.cxx
   '';
 
+  doInstallCheck = true;
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir $out/Applications
     mv $out/bin/*.app $out/Applications
@@ -204,9 +208,9 @@ stdenv.mkDerivation rec {
 
   passthru.tests = {
     lib3mf_support =
-      runCommand "${pname}-lib3mf-support-test"
+      runCommand "${finalAttrs.pname}-lib3mf-support-test"
         {
-          nativeBuildInputs = [ openscad ];
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
         }
         ''
           echo "cube([1, 1, 1]);" | openscad -o cube.3mf -
@@ -214,4 +218,4 @@ stdenv.mkDerivation rec {
           mv cube-import.3mf $out
         '';
   };
-}
+})
