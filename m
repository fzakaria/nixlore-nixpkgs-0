From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsidplayfp: 2.16.1 -> 3.0.2
Date: Wed, 06 May 2026 00:32:02 +0000
Message-ID: <517074.patch.ad71e926ec9f@nixpkgs.nixlore.dev>
In-Reply-To: <517074@nixpkgs.nixlore.dev>
References: <517074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517074/commits/ad71e926ec9f8f965711ea6662dfbd50d614a98f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/li/libsidplayfp/package.nix | 39 +++++++++++-------------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index dab256cfe4ad..a987e57144e8 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -10,7 +10,7 @@
   doxygen,
   graphviz,
   libexsid,
-  libgcrypt,
+  libresidfp,
   libusb1,
   perl,
   pkg-config,
@@ -19,24 +19,29 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsidplayfp";
-  version = "2.16.1";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libsidplayfp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-gOnLjOw9TN2b0ne7Otm5DZhV/2D1xjLxwnaYilnlBgc=";
+    hash = "sha256-T0No3gxlG/IHHReJ23ET9MYvKgMgCP+e9YivBbLQm0I=";
   };
 
-  outputs = [ "out" ] ++ lib.optionals docSupport [ "doc" ];
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals docSupport [ "doc" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   postPatch = ''
     patchShebangs .
   '';
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     autoreconfHook
     perl
@@ -50,30 +55,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libexsid
-    libgcrypt
+    libresidfp
     libusb1
   ];
 
-  enableParallelBuilding = true;
-
   configureFlags = [
-    (lib.strings.enableFeature true "hardsid")
-    (lib.strings.withFeature true "gcrypt")
     (lib.strings.withFeature true "exsid")
     (lib.strings.withFeature true "usbsid")
-    # Supposedly runtime detection only supported on GCC
-    # https://github.com/libsidplayfp/libsidplayfp/commit/65874166b14d44467782d2996f7b644fbde0ee87
-    # __builtin_cpu_supports on GCC's list of x86 built-in functions
-    (lib.strings.withFeatureAs true "simd" (
-      if (stdenv.cc.isGNU && stdenv.hostPlatform.isx86) then "runtime" else "none"
-    ))
     (lib.strings.enableFeature finalAttrs.finalPackage.doCheck "tests")
   ];
 
-  # Make Doxygen happy with the setup, reduce log noise
-  env.FONTCONFIG_FILE = lib.optionalString docSupport (makeFontsConf {
-    fontDirectories = [ ];
-  });
+  enableParallelBuilding = true;
 
   preBuild = ''
     # Reduce noise from fontconfig during doc building
@@ -89,6 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
     mv docs/html $doc/share/doc/libsidplayfp/
   '';
 
+  # Make Doxygen happy with the setup, reduce log noise
+  env.FONTCONFIG_FILE = lib.optionalString docSupport (makeFontsConf {
+    fontDirectories = [ ];
+  });
+
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = gitUpdater {
