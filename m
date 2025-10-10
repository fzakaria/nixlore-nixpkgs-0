From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picotool: 2.1.1 -> 2.2.0-a4
Date: Fri, 10 Oct 2025 13:35:54 +0000
Message-ID: <450680.patch.1a9647db525d@nixpkgs.nixlore.dev>
In-Reply-To: <450680@nixpkgs.nixlore.dev>
References: <450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450680/commits/1a9647db525d2fc12e639ca9300d8f05e2dca624
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a4 refers to the new rp2350-a4, not an alpha version.
---
 pkgs/by-name/pi/picotool/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pi/picotool/package.nix b/pkgs/by-name/pi/picotool/package.nix
index 2e60a2b57e80..c1051c67040c 100644
--- a/pkgs/by-name/pi/picotool/package.nix
+++ b/pkgs/by-name/pi/picotool/package.nix
@@ -6,30 +6,22 @@
   pkg-config,
   libusb1,
   pico-sdk,
-  mbedtls_2,
+  mbedtls,
   versionCheckHook,
   gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "picotool";
-  version = "2.1.1";
+  version = "2.2.0-a4";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "picotool";
     tag = finalAttrs.version;
-    hash = "sha256-WA17FXSUGylzUcbvzgAGCeds+XeuSvDlgFBJD10ERVY=";
+    hash = "sha256-kIB/ODAvwWWoAQDq2cMiFuNWjzzLgPuRQv0NluWYU+Y=";
   };
 
-  postPatch = ''
-    # necessary for signing/hashing support. our pico-sdk does not come with
-    # it by default, and it shouldn't due to submodule size. pico-sdk uses
-    # an upstream version of mbedtls 2.x so we patch ours in directly.
-    substituteInPlace lib/CMakeLists.txt \
-      --replace-fail "''$"'{PICO_SDK_PATH}/lib/mbedtls' '${mbedtls_2.src}'
-  '';
-
   buildInputs = [
     libusb1
     pico-sdk
@@ -38,11 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
   ];
-  cmakeFlags = [ "-DPICO_SDK_PATH=${pico-sdk}/lib/pico-sdk" ];
-
-  postInstall = ''
-    install -Dm444 ../udev/99-picotool.rules -t $out/etc/udev/rules.d
-  '';
+  cmakeFlags = [
+    "-DPICO_SDK_PATH=${pico-sdk}/lib/pico-sdk"
+  ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
