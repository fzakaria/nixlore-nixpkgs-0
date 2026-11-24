From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stuntrally: build MyGUI and the game as C++17
Date: Tue, 24 Nov 2026 06:57:19 +0000
Message-ID: <592449.patch.710de4985ce4@nixpkgs.nixlore.dev>
In-Reply-To: <592449@nixpkgs.nixlore.dev>
References: <592449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592449/commits/710de4985ce44dd6cd338fbc1ec6885ded6ce1e2
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stuntrally/mygui.nix   | 6 ++----
 pkgs/by-name/st/stuntrally/package.nix | 5 +++++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stuntrally/mygui.nix b/pkgs/by-name/st/stuntrally/mygui.nix
index 74d7154a3e95..284a94f94810 100644
--- a/pkgs/by-name/st/stuntrally/mygui.nix
+++ b/pkgs/by-name/st/stuntrally/mygui.nix
@@ -32,10 +32,6 @@ stdenv.mkDerivation {
     substituteInPlace CMakeLists.txt \
       --replace-fail 'cmake_minimum_required(VERSION 2.6)' \
                      'cmake_minimum_required(VERSION 3.10)'
-
-    # std::allocator<void>::const_pointer was removed in C++20
-    substituteInPlace MyGUIEngine/include/MyGUI_Allocator.h \
-      --replace-fail "typename std::allocator<void>::const_pointer = 0" "const void* = 0"
   '';
 
   nativeBuildInputs = [
@@ -58,6 +54,8 @@ stdenv.mkDerivation {
     (lib.cmakeBool "MYGUI_BUILD_TOOLS" false)
     (lib.cmakeBool "MYGUI_DONT_USE_OBSOLETE" true)
     (lib.cmakeFeature "MYGUI_RENDERSYSTEM" "8")
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
+    (lib.cmakeBool "CMAKE_CXX_STANDARD_REQUIRED" true)
   ];
 
   meta = {
diff --git a/pkgs/by-name/st/stuntrally/package.nix b/pkgs/by-name/st/stuntrally/package.nix
index f95558204b65..11bdcd0814fc 100644
--- a/pkgs/by-name/st/stuntrally/package.nix
+++ b/pkgs/by-name/st/stuntrally/package.nix
@@ -80,6 +80,11 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
   ];
 
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
+    (lib.cmakeBool "CMAKE_CXX_STANDARD_REQUIRED" true)
+  ];
+
   installPhase = ''
     runHook preInstall
 
