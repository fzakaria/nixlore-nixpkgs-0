From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] friction-graphics: 1.0.0-rc3 -> 1.0.0, modernize
Date: Tue, 24 Nov 2026 18:07:17 +0000
Message-ID: <592663.patch.41acc3427354@nixpkgs.nixlore.dev>
In-Reply-To: <592663@nixpkgs.nixlore.dev>
References: <592663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592663/commits/41acc34273542db666446f441ef986ea7357b576
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/friction-graphics/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
index 08e60e07e347..9022b29f3cf9 100644
--- a/pkgs/by-name/fr/friction-graphics/package.nix
+++ b/pkgs/by-name/fr/friction-graphics/package.nix
@@ -22,20 +22,22 @@
   python3,
   libx11,
   zlib,
-  enableWayland ? false,
 }:
 
-clangStdenv.mkDerivation rec {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "friction";
-  version = "1.0.0-rc.3";
+  version = "1.0.0";
   src = fetchFromGitHub {
     owner = "friction2d";
     repo = "friction";
-    rev = "v${version}";
-    hash = "sha256-JUDqjUhtYiDll7bTNmYCItT8eQHS5pV38OwqiTXKowM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6sBHwyqcyJwccWCVW5w5R90bYBBMP/L1ROREM5bf16I=";
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -75,7 +77,7 @@ clangStdenv.mkDerivation rec {
     "-DQSCINTILLA_LIBRARIES=${
       if clangStdenv.hostPlatform.isDarwin then "libqscintilla2.dylib" else "libqscintilla2.so"
     }"
-    "-DCMAKE_INSTALL_RPATH=${lib.makeLibraryPath buildInputs}"
+    "-DCMAKE_INSTALL_RPATH=${lib.makeLibraryPath finalAttrs.buildInputs}"
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
     "-DCMAKE_OSX_DEPLOYMENT_TARGET=12.7"
@@ -84,9 +86,6 @@ clangStdenv.mkDerivation rec {
 
   postPatch = ''
     grep -rl 'hb' src/skia | xargs sed -Ei 's/(["<])(hb.*\.h)/\1harfbuzz\/\2/'
-  ''
-  + lib.optionalString enableWayland ''
-    sed -i '/qputenv("QT_QPA_PLATFORM", "xcb")/d' src/core/appsupport.cpp
   '';
 
   meta = {
@@ -98,4 +97,4 @@ clangStdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ socksy ];
     mainProgram = "friction";
   };
-}
+})
