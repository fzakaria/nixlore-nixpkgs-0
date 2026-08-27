From: "Mauritius Clemens" <gitlab@janitor.chat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crow-translate: 4.0.2 -> 4.1.0
Date: Thu, 27 Aug 2026 10:47:49 +0000
Message-ID: <557010.patch.3184f9682b18@nixpkgs.nixlore.dev>
In-Reply-To: <557010@nixpkgs.nixlore.dev>
References: <557010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557010/commits/3184f9682b18cc74e85e18f40fcb8a1c3c1836fb
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crow-translate/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
index 45d7939ad4c5..9873a82854a6 100644
--- a/pkgs/by-name/cr/crow-translate/package.nix
+++ b/pkgs/by-name/cr/crow-translate/package.nix
@@ -3,25 +3,28 @@
   stdenv,
   fetchFromGitLab,
   cmake,
+  espeak-ng,
   leptonica,
+  pkg-config,
   qt6,
   tesseract,
   testers,
   kdePackages,
   onnxruntime,
   withPiper ? true,
+  withTts ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crow-translate";
-  version = "4.0.2";
+  version = "4.1.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "office";
     repo = "crow-translate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hrxYC6zdh4aG9AkHZcnOE5jihJSo3xrq0hzBRE8NtRw=";
+    hash = "sha256-A7B/NneWCKLy2BWPOTSXr9CIbSHkL3xih9QMwmEPG34=";
     fetchSubmodules = true;
   };
 
@@ -32,13 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     kdePackages.extra-cmake-modules
     qt6.qttools
     qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
+    kdePackages.kiconthemes
     kdePackages.kwayland
+    espeak-ng
     leptonica
     tesseract
     qt6.qtbase
@@ -52,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "ONNXRuntime_USE_STATIC" false)
     (lib.cmakeBool "WITH_PIPER_TTS" withPiper)
+    (lib.cmakeBool "WITH_TTS" withTts)
+    (lib.cmakeBool "ESPEAKNG_USE_SYSTEM" true)
   ];
   # Necessary for KWin D-BUS authorization for taking screenshots, without
   # which the app falls back to interactive capture, which has some limitations.
