From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ruffle: remove open264 override
Date: Sun, 05 Oct 2025 18:55:23 +0000
Message-ID: <448931.patch.5faf70b127ff@nixpkgs.nixlore.dev>
In-Reply-To: <448931@nixpkgs.nixlore.dev>
References: <448931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448931/commits/5faf70b127ff53565041b21854802b3905a32c53
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cisco openh264 won't cut a 2.5.2 release for ruffle and so ruffle
upstream has decided to hold back their openh264 dependency due to
flatpak dropping it due to ABI breakage. Instead, patch ruffle to
accept any openh264 version in nixpkgs.

- https://github.com/cisco/openh264/issues/3837 (original issue)
- https://github.com/cisco/openh264/pull/3868 (patch)
- https://github.com/cisco/openh264/issues/3873 (reason for using 2.4.1)

This removes the security vulnerability CVEs for 2.4.1.
---
 pkgs/by-name/ru/ruffle/package.nix | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 83b8d0837682..6f4a11b8decf 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -36,6 +36,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-u12Qfc0fmcs7TU35/gqfRxjSpw9SDbc4+ebR7lGpvJI=";
   };
 
+  postPatch =
+    let
+      versionList = lib.versions.splitVersion openh264.version;
+      major = lib.elemAt versionList 0;
+      minor = lib.elemAt versionList 1;
+      patch = lib.elemAt versionList 2;
+    in
+    ''
+      substituteInPlace video/external/src/decoder/openh264.rs \
+        --replace-fail "OpenH264Version(2, 4, 1)" \
+                       "OpenH264Version(${major}, ${minor}, ${patch})"
+    '';
+
   cargoHash = "sha256-v/3vf7YYJiz+PMBsznvOJsNLtv6bEQ9pffAI33rLVuw=";
   cargoBuildFlags = lib.optional withRuffleTools "--workspace";
 
@@ -66,27 +79,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
   ];
 
-  # Prevents ruffle from downloading openh264 at runtime for Linux
-  openh264-241 =
-    if stdenv.hostPlatform.isLinux then
-      openh264.overrideAttrs (_: rec {
-        version = "2.4.1";
-        src = fetchFromGitHub {
-          owner = "cisco";
-          repo = "openh264";
-          tag = "v${version}";
-          hash = "sha256-ai7lcGcQQqpsLGSwHkSs7YAoEfGCIbxdClO6JpGA+MI=";
-        };
-      })
-    else
-      null;
-
   runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux (
     [
       wayland
       libxkbcommon
       vulkan-loader
-      finalAttrs.openh264-241
+      openh264
     ]
     ++ lib.optionals withX11 [
       libXcursor
