From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat-web: remove reference to rust sysroot
Date: Thu, 18 Dec 2025 17:39:44 +0000
Message-ID: <472116.patch.01c13a007164@nixpkgs.nixlore.dev>
In-Reply-To: <472116@nixpkgs.nixlore.dev>
References: <472116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472116/commits/01c13a0071643e6f3a8e164a5f8aef56c016736c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before: /nix/store/wapf19anb56v5g0nmrl5mim0ljv6cq8n-fluffychat-web-2.3.1           1.6 GiB
After:  /nix/store/wy98llxy71avdb7aars1778z0fjpyg7n-fluffychat-web-2.3.1          42.9 MiB
(cherry picked from commit 69965e6680a61f45b7fb0319722bc591a7a00621)
---
 pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix b/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
index b063497368e7..9110a7ba26c3 100644
--- a/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
+++ b/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
@@ -15,24 +15,24 @@
   binaryen,
   writableTmpDirAsHomeHook,
   runCommand,
+  removeReferencesTo,
 }:
 
 let
   pubSources = fluffychat-web.pubspecLock.dependencySources;
 
   # wasm-pack doesn't take 'RUST_SRC_PATH' into consideration
-  rustcWithLibSrc = buildPackages.rustc.override {
-    sysroot = symlinkJoin {
-      name = "rustc_unwrapped_with_libsrc";
-      paths = [
-        buildPackages.rustc.unwrapped
-      ];
-      postBuild = ''
-        mkdir -p $out/lib/rustlib/src/rust
-        ln -s ${rustPlatform.rustLibSrc} $out/lib/rustlib/src/rust/library
-      '';
-    };
+  sysroot = symlinkJoin {
+    name = "rustc_unwrapped_with_libsrc";
+    paths = [
+      buildPackages.rustc.unwrapped
+    ];
+    postBuild = ''
+      mkdir -p $out/lib/rustlib/src/rust
+      ln -s ${rustPlatform.rustLibSrc} $out/lib/rustlib/src/rust/library
+    '';
   };
+  rustcWithLibSrc = buildPackages.rustc.override { inherit sysroot; };
 in
 
 # https://github.com/krille-chan/fluffychat/blob/main/scripts/prepare-web.sh
@@ -80,6 +80,7 @@ stdenv.mkDerivation {
     wasm-bindgen-cli_0_2_100
     binaryen
     writableTmpDirAsHomeHook
+    removeReferencesTo
   ];
 
   buildPhase = ''
@@ -103,6 +104,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  # fix rustc leaking into closure
+  # fluffychat-web should not reference build-time dependencies
+  preFixup = ''
+    find $out -name "*.wasm" -exec remove-references-to -t ${sysroot} {} +
+  '';
+
   env = {
     # Build a pub cache from fluffychat, as dart-vodozemac should be a subset
     # This is required because dart-vodozemac, as a pub, doesn't have a pubspec.lock
