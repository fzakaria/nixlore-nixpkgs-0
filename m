From: "Timon" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite: 0-unstable-2026-10-05 -> 0-unstable-2026-11-23
Date: Mon, 23 Nov 2026 13:31:10 +0000
Message-ID: <592126.patch.f1d715e6d8f6@nixpkgs.nixlore.dev>
In-Reply-To: <592126@nixpkgs.nixlore.dev>
References: <592126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592126/commits/f1d715e6d8f63b09cc5f94d38d34cc974906384f
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix | 53 ++++++++++++++--------------
 pkgs/by-name/gr/graphite/update.nu   |  4 ---
 2 files changed, 26 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index 827fa7c4e7f0..6c540348c09e 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchurl,
   fetchzip,
   rustPlatform,
   fetchNpmDeps,
@@ -14,12 +13,13 @@
   binaryen,
   cargo-about,
   nodejs,
-  wasm-bindgen-cli_0_2_121,
+  wasm-bindgen-cli_0_2_129,
   xz,
   removeReferencesTo,
   cef-binary,
   wayland,
   openssl,
+  aws-lc,
   vulkan-loader,
   libGL,
   libxkbcommon,
@@ -29,16 +29,15 @@
 }:
 
 let
-  version = "0-unstable-2026-10-05";
-  rev = "e38fab22455c45068fcd1eb976afb0c088fa222d";
+  version = "0-unstable-2026-11-23";
+  rev = "73c1da7404b2182ab92fbb2ed9957af627c1ddc7";
 
-  srcHash = "sha256-lKNJwRJRrtLh/0cQNFnBss2DYZp8UkoP0pkI1pQEB0Y=";
-  shaderHash = "sha256-SBJt5iEBvHM4cirnrBVUHtC0bnw8ZUQW9oEs6P02AKc=";
-  cargoHash = "sha256-5WhnrB+8eZSQ1dPJlG+pFffR3VF12NUkCn0AAoDByYM=";
+  srcHash = "sha256-QDj9epOE+CPwNxH1/kzkXIlW7EGH1cgeL5mJGaLNUyY=";
+  cargoHash = "sha256-bNWPcqc94NGbQMXUl960pfsjxHO8YzWZpzOLxlD9DBk=";
   npmHash = "sha256-VUNW+YfBvJc3EyigULBdv4Uqb+vKgTjrDMOAVk1DCvI=";
 
-  brandingRev = "6687dc6d3d8552948458d00d35e2bee3a40ab66b";
-  brandingHash = "sha256-yD4O50gz2mtby1h4o+9PqjMfYmTbBOX6XDc5Ez5fgnY=";
+  brandingRev = "38176c494d7cf0bde3bdf45e6a318ae6a9d89229";
+  brandingHash = "sha256-w5vHwBDJA5i3ygcH1Qp1K/W+qI0BiZTzVjEaA0drtmg=";
 
   src = fetchFromGitHub {
     owner = "GraphiteEditor";
@@ -47,11 +46,6 @@ let
     hash = srcHash;
   };
 
-  shaders = fetchurl {
-    url = "https://raw.githubusercontent.com/timon-schelling/graphite-artifacts/refs/heads/main/rev/${rev}/raster_nodes_shaders_entrypoint.wgsl";
-    hash = shaderHash;
-  };
-
   branding = fetchzip {
     url = "https://github.com/Keavon/graphite-branded-assets/archive/${brandingRev}.tar.gz";
     hash = brandingHash;
@@ -64,6 +58,7 @@ let
     libGL
     wayland
     openssl
+    aws-lc
     libxkbcommon
     libxcursor
     libxcb
@@ -95,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     npmHooks.npmConfigHook
     binaryen
-    wasm-bindgen-cli_0_2_121
+    wasm-bindgen-cli_0_2_129
     nodejs
     cargo-about
     removeReferencesTo
@@ -132,7 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   env.CEF_PATH = cefPath;
-  env.RASTER_NODES_SHADER_PATH = shaders;
   env.GRAPHITE_GIT_COMMIT_HASH = finalAttrs.src.rev;
 
   buildPhase = ''
@@ -180,19 +174,24 @@ stdenv.mkDerivation (finalAttrs: {
       combines layer-based compositing with node-based generative design.
     '';
 
-    # All Graphite code is licensed under the Apache License 2.0.
+    # All Graphite code is dual-licensed under the MIT and Apache 2.0 licenses.
     # This derivation also bundles the official branding assets
     # which are licensed under the separate Graphite Branding License.
-    license = with lib.licenses; [
-      asl20
-      (mkLicense {
-        shortName = "graphite";
-        fullName = "Graphite Branding License";
-        url = "https://graphite.art/license/#branding";
-        free = false;
-        redistributable = true;
-      })
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          mit
+          asl20
+        ])
+        (mkLicense {
+          shortName = "graphite";
+          fullName = "Graphite Branding License";
+          url = "https://graphite.art/license/#branding";
+          free = false;
+          redistributable = true;
+        })
+      ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ timon ];
   };
diff --git a/pkgs/by-name/gr/graphite/update.nu b/pkgs/by-name/gr/graphite/update.nu
index b4d8e4667dd4..4b047132184e 100755
--- a/pkgs/by-name/gr/graphite/update.nu
+++ b/pkgs/by-name/gr/graphite/update.nu
@@ -6,16 +6,12 @@
 let pkg = "./pkgs/by-name/gr/graphite/package.nix"
 let rev = open $pkg | lines | where ($it | str contains 'rev = "') | first | str trim | parse 'rev = "{rev}";' | get 0.rev
 
-let shader_url = $"https://raw.githubusercontent.com/timon-schelling/graphite-artifacts/refs/heads/main/rev/($rev)/raster_nodes_shaders_entrypoint.wgsl"
-let shader_hash = ^nix store prefetch-file --hash-type sha256 $shader_url --json | from json | get hash
-
 let branding = http get $"https://raw.githubusercontent.com/GraphiteEditor/Graphite/($rev)/.branding" | lines
 let branding_url = $branding | get 0
 let branding_rev = $branding_url | path basename | str replace ".tar.gz" ""
 let branding_hash = ^nix store prefetch-file --hash-type sha256 --unpack $branding_url --json | from json | get hash
 
 open $pkg
-| str replace --regex 'shaderHash = "[^"]*"' $'shaderHash = "($shader_hash)"'
 | str replace --regex 'brandingRev = "[^"]*"' $'brandingRev = "($branding_rev)"'
 | str replace --regex 'brandingHash = "[^"]*"' $'brandingHash = "($branding_hash)"'
 | save --force $pkg
