From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openlogi: sign the macOS app bundle after fixup
Date: Tue, 01 Dec 2026 17:26:13 +0000
Message-ID: <596195.patch.2b33e2de6823@nixpkgs.nixlore.dev>
In-Reply-To: <596195@nixpkgs.nixlore.dev>
References: <596195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596195/commits/2b33e2de68231bfda27562f176cd422876976b95
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlogi/package.nix | 34 ++++++++++++++++------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 7dde027f4431..237dbd03a42b 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -15,6 +15,7 @@
   openssl,
   pkg-config,
   ps,
+  rcodesign,
   versionCheckHook,
   vulkan-loader,
   wayland,
@@ -81,6 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cargo-bundle
+    rcodesign
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     makeBinaryWrapper
@@ -215,20 +217,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # GPUI (Blade) dlopen()s its Vulkan/Wayland/GL backends at runtime, so they
   # are invisible to the linker and must be on the wrapper's search path.
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    for program in openlogi-desktop openlogi-overlay; do
-      wrapProgram "$out/bin/$program" \
-        --suffix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [
-            libGL
-            libxcb
-            libxkbcommon
-            vulkan-loader
-            wayland
-          ]
-        }"
-    done
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      rcodesign sign "$out/Applications/OpenLogi.app"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      for program in openlogi-desktop openlogi-overlay; do
+        wrapProgram "$out/bin/$program" \
+          --suffix LD_LIBRARY_PATH : "${
+            lib.makeLibraryPath [
+              libGL
+              libxcb
+              libxkbcommon
+              vulkan-loader
+              wayland
+            ]
+          }"
+      done
+    '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
