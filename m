From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: honor WEBKIT_DISABLE_DMABUF_RENDERER, add dotool and gsettings schemas on Linux
Date: Wed, 04 Nov 2026 12:54:37 +0000
Message-ID: <583182.patch.cda4b8f9af76@nixpkgs.nixlore.dev>
In-Reply-To: <583182@nixpkgs.nixlore.dev>
References: <583182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583182/commits/cda4b8f9af7602d3e6c03a6e5e84c9af6182c350
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport cjpais/Handy#2249 so an explicit WEBKIT_DISABLE_DMABUF_RENDERER
(e.g. =0) is respected, keeping the crash-protective default when unset,
and make the wrapper use --set-default to match. Also put dotool on the
wrapper PATH, since Handy spawns it for paste and typing on Wayland, and
add gsettings-desktop-schemas to the runtime inputs.

Assisted-by: omp (openai-codex/gpt-6.1-sol)
---
 pkgs/by-name/ha/handy/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index 138b0f9c61d6..2163458c88b1 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   pkg-config,
   cmake,
@@ -36,6 +37,8 @@
   libx11,
   pipewire,
   alsa-plugins,
+  gsettings-desktop-schemas,
+  dotool,
   wrapGAppsHook4,
 
   # Cross-platform
@@ -67,6 +70,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-3j73ss9pwkcK4MfeNY/9PFp//Cbc0OSICDdlmHprSso=";
   };
 
+  patches = [
+    # Keep DMA-BUF rendering disabled by default, but honor an explicit
+    # WEBKIT_DISABLE_DMABUF_RENDERER so users can opt out with =0.
+    # https://github.com/cjpais/Handy/pull/2249
+    (fetchpatch {
+      name = "honor-webkit-disable-dmabuf-renderer.patch";
+      url = "https://github.com/cjpais/Handy/commit/48a3d8e9ee456c1c6a3b7223779271c457890b4d.patch";
+      includes = [ "src-tauri/src/main.rs" ];
+      hash = "sha256-Yo62689hWkdL/+u5FJiMQcdx+17vll1EZMQONEEgTv4=";
+    })
+  ];
+
   cargoRoot = "src-tauri";
   cargoHash = "sha256-I9OLUF96PgqdcYlycBICfl43rENkiyzZDLmtmnNX87A=";
 
@@ -143,6 +158,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     vulkan-headers
     glib-networking
     libx11
+    gsettings-desktop-schemas
   ];
 
   ortLibLocation = "${lib.getLib onnxruntime}/lib";
@@ -196,10 +212,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
-      --set WEBKIT_DISABLE_DMABUF_RENDERER 1
+      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1
       --set ALSA_PLUGIN_DIR "${finalAttrs.passthru.alsaPluginDirectory}"
       # Disable the in-app updater
       --set HANDY_DISABLE_UPDATER 1
+      # Handy shells out to dotool for paste and typing on Wayland
+      --prefix PATH : ${lib.makeBinPath [ dotool ]}
     )
   '';
 
