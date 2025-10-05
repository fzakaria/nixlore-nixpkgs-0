From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ruffle: add `withX11` custom argument; clean-up arguments
Date: Sun, 05 Oct 2025 18:55:22 +0000
Message-ID: <448931.patch.3c023c2bbb7a@nixpkgs.nixlore.dev>
In-Reply-To: <448931@nixpkgs.nixlore.dev>
References: <448931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448931/commits/3c023c2bbb7ae076e7963d70322b626d8024c02d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow for building ruffle without any X11 dependencie, create a
custom pacakge attribute `withX`. This also substitutes the `xorg`
attribute for flattened versions of each library listed separately for
exactness.

All custom package attributes are placed at the end of the
argument list for readability.
---
 pkgs/by-name/ru/ruffle/package.nix | 36 +++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 2e678bb7e129..83b8d0837682 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -2,14 +2,17 @@
   lib,
   stdenv,
   rustPlatform,
-  withRuffleTools ? false,
   fetchFromGitHub,
   jre_minimal,
   pkg-config,
   autoPatchelfHook,
   alsa-lib,
   wayland,
-  xorg,
+  libXcursor,
+  libXrandr,
+  libXi,
+  libX11,
+  libxcb,
   vulkan-loader,
   udev,
   libxkbcommon,
@@ -18,7 +21,10 @@
   curl,
   jq,
   nix-update,
+  withX11 ? true,
+  withRuffleTools ? false,
 }:
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
   version = "0.2.0-nightly-2025-10-05";
@@ -75,17 +81,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     else
       null;
 
-  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
-    wayland
-    xorg.libXcursor
-    xorg.libXrandr
-    xorg.libXi
-    xorg.libX11
-    xorg.libxcb
-    libxkbcommon
-    vulkan-loader
-    finalAttrs.openh264-241
-  ];
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux (
+    [
+      wayland
+      libxkbcommon
+      vulkan-loader
+      finalAttrs.openh264-241
+    ]
+    ++ lib.optionals withX11 [
+      libXcursor
+      libXrandr
+      libXi
+      libX11
+      libxcb
+    ]
+  );
 
   postInstall = ''
     mv $out/bin/ruffle_desktop $out/bin/ruffle
