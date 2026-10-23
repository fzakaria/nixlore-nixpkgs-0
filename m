From: "Nivalux" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_tile: modernize and adopt
Date: Fri, 23 Oct 2026 09:30:57 +0000
Message-ID: <577731.patch.fe1e1d78aa74@nixpkgs.nixlore.dev>
In-Reply-To: <577731@nixpkgs.nixlore.dev>
References: <577731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577731/commits/fe1e1d78aa74fcc31a70cccbb098de65afeb2e84
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../http/apache-modules/mod_tile/default.nix  | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
index 9733faa9168f..cdc8368c8456 100644
--- a/pkgs/servers/http/apache-modules/mod_tile/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_tile/default.nix
@@ -22,21 +22,25 @@
   iana-etc,
   nix-update-script,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mod_tile";
   version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "openstreetmap";
     repo = "mod_tile";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zDe+pFzK16K+8I0v1Z7p83PIgQlVDbjcnD4vzwdB1Oo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
+    apacheHttpd
+    curl
   ];
 
   buildInputs = [
@@ -62,7 +66,7 @@ stdenv.mkDerivation rec {
     (lib.cmakeFeature "CMAKE_INSTALL_MANDIR" "share/man")
     (lib.cmakeFeature "CMAKE_INSTALL_MODULESDIR" "modules")
     (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "")
-    (lib.cmakeBool "ENABLE_TESTS" doCheck)
+    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   # And use DESTDIR to define the install destination
@@ -87,7 +91,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/openstreetmap/mod_tile";
     description = "Efficiently render and serve OpenStreetMap tiles using Apache and Mapnik";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ jglukasik ];
+    maintainers = with lib.maintainers; [
+      jglukasik
+      nivalux
+    ];
     platforms = lib.platforms.linux;
   };
-}
+})
