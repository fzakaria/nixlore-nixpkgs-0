From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayvr: Fix OpenVR compatibility
Date: Sun, 06 Sep 2026 20:58:24 +0000
Message-ID: <560690.patch.99d9a4d6cd0a@nixpkgs.nixlore.dev>
In-Reply-To: <560690@nixpkgs.nixlore.dev>
References: <560690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560690/commits/99d9a4d6cd0af0b8e471e182ce7a9628af0c064e
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WayVR will complain about missing libraries when running with --openxr
for use with SteamVR, This adds the missing libraries needed for it to
work
---
 pkgs/by-name/wa/wayvr/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 7c65df65d21e..629dbd4bca14 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -30,6 +30,9 @@
   wayland,
   wayvr,
   xwayland-satellite,
+  makeWrapper,
+  libGL,
+  libuuid,
   withOpenVR ? !stdenv.hostPlatform.isAarch64,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -53,8 +56,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    rustPlatform.bindgenHook
+    makeWrapper
     autoPatchelfHook
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
@@ -78,7 +82,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
     vulkan-loader
   ]
-  ++ lib.optionals withOpenVR [ openvr ];
+  ++ lib.optionals withOpenVR [
+    libGL
+    openvr
+    libuuid
+  ];
 
   env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
 
@@ -103,8 +111,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     install -D wayvr/wayvr.desktop -t $out/share/applications
     install -D wayvr/wayvr.svg -t $out/share/icons/hicolor/scalable/apps
-
     rm $out/bin/prost_build
+
+    # This really is not optimal but wayvr will complain about missing libraries and refuse to start with --openvr.
+    # steam-run *should* provide most of these libraries but for some whatever reason it doesnt, this is a workaround for now.
+    wrapProgram $out/bin/wayvr \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
   '';
 
   preFixup = ''
