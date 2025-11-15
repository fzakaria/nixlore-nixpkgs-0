From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feather-tk: 0.4.0 -> 0.5.0
Date: Sat, 15 Nov 2025 14:04:46 +0000
Message-ID: <461928.patch.e2dc3aec0e0d@nixpkgs.nixlore.dev>
In-Reply-To: <461928@nixpkgs.nixlore.dev>
References: <461928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461928/commits/e2dc3aec0e0d228f9e261d492ff5ac2a78eb91a6
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather-tk/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index 8f1890ed47cf..8ce5d7fd6857 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   python3,
   freetype,
-  glfw,
+  SDL2,
   gtk3,
   libGL,
   libpng,
@@ -26,15 +26,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "feather-tk";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "darbyjohnston";
     repo = "feather-tk";
     tag = finalAttrs.version;
-    hash = "sha256-hcV99y14o3YFUtKDLEKaR7MxBB3pBdd3sferrYvtvYw=";
+    hash = "sha256-QcFeC8+SrDRUh6Ctl7+u4YeWhXIxW4ks/aWH3UtppAA=";
   };
 
+  postPatch = ''
+    substituteInPlace lib/ftk/GL/CMakeLists.txt \
+      --replace-fail "SDL2::SDL2-static" "SDL2::SDL2"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -43,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     freetype
-    glfw
+    SDL2
     lunasvg
     plutovg
     nlohmann_json
@@ -70,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "feather_tk_PYTHON" enablePython)
     (lib.cmakeBool "feather_tk_TESTS" enableTests)
     (lib.cmakeBool "feather_tk_EXAMPLES" enableExamples)
+    (lib.cmakeBool "feather_tk_SDL2" true)
+    (lib.cmakeBool "feather_tk_SDL3" false)
     (lib.cmakeFeature "feather_tk_BUILD" "default")
   ];
 
