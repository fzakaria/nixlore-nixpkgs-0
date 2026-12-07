From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-vinput: 2.4.2 -> 2.5.0
Date: Mon, 07 Dec 2026 04:17:43 +0000
Message-ID: <598593.patch.cb1292613297@nixpkgs.nixlore.dev>
In-Reply-To: <598593@nixpkgs.nixlore.dev>
References: <598593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598593/commits/cb129261329769252f157c1d83baa81d4c24c5a5
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fcitx5-vinput/fcitx5-vinput/releases/tag/v2.5.0

Assisted-by: Codex CLI 0.172.0 (model DeepSeek-V4.1-Flash)
---
 pkgs/by-name/fc/fcitx5-vinput/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-vinput/package.nix b/pkgs/by-name/fc/fcitx5-vinput/package.nix
index 23cdddf48463..6edd2b2328ed 100644
--- a/pkgs/by-name/fc/fcitx5-vinput/package.nix
+++ b/pkgs/by-name/fc/fcitx5-vinput/package.nix
@@ -12,10 +12,7 @@
   systemdLibs,
   curl,
   libarchive,
-  openssl,
-  pipewire,
-  cli11,
-  nlohmann_json,
+  libpulseaudio,
   clang,
   mold,
   onnxruntime,
@@ -28,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-vinput" + lib.optionalString (!enableLocalAsr) "-lite";
-  version = "2.4.2";
+  version = "2.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -37,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fcitx5-vinput";
     repo = "fcitx5-vinput";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jZxyxDEUYuGDh7c27yiGYn6BW0KzfgwX+HW9nXmvCoo=";
+    hash = "sha256-T1DI9WXTWJ8pNbCa1JHbLyvbpt4oqaGtDb48cBsq89U=";
   };
 
   nativeBuildInputs = [
@@ -57,11 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     systemdLibs
     curl
     libarchive
-    openssl
-    pipewire
+    libpulseaudio
     qt6.qtbase
-    cli11
-    nlohmann_json
   ]
   ++ lib.optionals enableLocalAsr [
     onnxruntime
@@ -74,8 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     # that directory. "system" links against the store copies instead and installs nothing.
     (lib.cmakeFeature "VINPUT_RUNTIME_MODE" "system")
     (lib.cmakeBool "VINPUT_ENABLE_LOCAL_ASR" enableLocalAsr)
-    (lib.cmakeBool "VINPUT_FETCH_CLI11" false)
-    (lib.cmakeBool "VINPUT_FETCH_NLOHMANN_JSON" false)
     (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeFeature "CMAKE_C_COMPILER" "clang")
     (lib.cmakeFeature "CMAKE_CXX_COMPILER" "clang++")
