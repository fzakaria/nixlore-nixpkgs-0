From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.39-unstable-2026-01-15 -> 0.0.39-unstable-2026-02-20
Date: Sat, 21 Feb 2026 14:01:41 +0000
Message-ID: <492782.patch.e8e15a59cd5e@nixpkgs.nixlore.dev>
In-Reply-To: <492782@nixpkgs.nixlore.dev>
References: <492782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492782/commits/e8e15a59cd5e01c38085b6d6930ab7d68524d70f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/rp/rpcs3/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index e9d92c320dd3..567ceffe0f1e 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -21,8 +21,8 @@
   wolfssl,
   python3,
   pugixml,
-  flatbuffers,
-  llvm_18,
+  protobuf_33,
+  llvm,
   cubeb,
   opencv,
   enableDiscordRpc ? false,
@@ -50,19 +50,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpcs3";
-  version = "0.0.39-unstable-2026-01-15";
+  version = "0.0.39-unstable-2026-02-20";
 
   src = fetchFromGitHub {
     owner = "RPCS3";
     repo = "rpcs3";
-    rev = "eaebd3426e7050c35beb8f24952d6da4d6a75360";
+    rev = "6bfb33279f6989f3ff9ea2dc40ef45d6aeb57ef8";
     postCheckout = ''
       cd $out/3rdparty
       git submodule update --init \
         fusion/fusion asmjit/asmjit yaml-cpp/yaml-cpp SoundTouch/soundtouch stblib/stb \
         feralinteractive/feralinteractive
     '';
-    hash = "sha256-iE7iZ66BSWI96a9DOeBQEx6NV+CtIyX0PXg3O2RXHWY=";
+    hash = "sha256-Cu4Zaze0FZ00sRvPtUzUkOiX5ZAHWTtmWa536gNOTNY=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_FAUDIO" true)
     (lib.cmakeBool "USE_SYSTEM_OPENAL" true)
     (lib.cmakeBool "USE_SYSTEM_PUGIXML" true)
-    (lib.cmakeBool "USE_SYSTEM_FLATBUFFERS" true)
+    (lib.cmakeBool "USE_SYSTEM_PROTOBUF" true)
     (lib.cmakeBool "USE_SYSTEM_SDL" true)
     (lib.cmakeBool "USE_SYSTEM_OPENCV" true)
     (lib.cmakeBool "USE_SYSTEM_CUBEB" true)
@@ -131,8 +131,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     pugixml
     sdl3
-    flatbuffers
-    llvm_18
+    protobuf_33
+    llvm
     libsm
     opencv.cxxdev
     cubeb
