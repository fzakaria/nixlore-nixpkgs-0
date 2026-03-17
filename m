From: "spr0u" <204455541+spr0u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: add nanum font dependency
Date: Tue, 17 Mar 2026 06:56:45 +0000
Message-ID: <500649.patch.2a346f581dd3@nixpkgs.nixlore.dev>
In-Reply-To: <500649@nixpkgs.nixlore.dev>
References: <500649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500649/commits/2a346f581dd31f24e46ee99d0b9bec24c8f04e2b
X-GitHub-Login: spr0u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OrcaSlicer crashes when opening the Preferences window if the nanum font is unavailable. This commit adds a font config to OrcaSlicer as a workaround.

upstream issue: https://github.com/OrcaSlicer/OrcaSlicer/issues/11641
---
 pkgs/by-name/or/orca-slicer/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 36e1193bc0fa..b7e67b9fb65c 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -29,7 +29,9 @@
   ilmbase,
   libsecret,
   libpng,
+  makeFontsConf,
   mpfr,
+  nanum,
   nlopt,
   opencascade-occt_7_6,
   openvdb,
@@ -60,6 +62,12 @@ let
           "--enable-secretstore"
         ];
       });
+
+  # Workaround for crash due to missing font
+  # https://github.com/OrcaSlicer/OrcaSlicer/issues/11641
+  fontsConf = makeFontsConf {
+    fontDirectories = [ nanum ];
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "orca-slicer";
@@ -218,6 +226,7 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }"
       --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+      --set FONTCONFIG_FILE "${fontsConf}"
       ${lib.optionalString withNvidiaGLWorkaround ''
         --set __GLX_VENDOR_LIBRARY_NAME mesa
         --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
