From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/46] grub2: Fix wrong freetype getting linked in cross
Date: Wed, 25 Feb 2026 19:06:42 +0000
Message-ID: <494120.patch.37b709f10959@nixpkgs.nixlore.dev>
In-Reply-To: <494120@nixpkgs.nixlore.dev>
References: <494120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494120/commits/37b709f10959559d2f58810404515c184db84633
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GRUB allows setting BUILD_PKG_CONFIG to a pkg-config that provides libraries for the building platform,
which is needed to get the correct freetype for build-grub-mkfont.
---
 pkgs/tools/misc/grub/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
index aa119dac9e8a..35acf233f794 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -596,7 +596,10 @@ stdenv.mkDerivation rec {
         echo 'echo "Compile grub2 with { kbdcompSupport = true; } to enable support for this command."' >> util/grub-kbdcomp.in
       '';
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    pkg-config
+  ];
   nativeBuildInputs = [
     bison
     flex
@@ -661,6 +664,12 @@ stdenv.mkDerivation rec {
     ./bootstrap --no-git --gnulib-srcdir=${gnulib}
 
     substituteInPlace ./configure --replace '/usr/share/fonts/unifont' '${unifont}/share/fonts'
+  ''
+  # build-grub-mkfont is built & run during build, need to find freetype for buildPlatform
+  + lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
+    configureFlagsArray+=(
+      "BUILD_PKG_CONFIG=$PKG_CONFIG_FOR_BUILD"
+    )
   '';
 
   postConfigure = ''
