From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tidal-hifi: add aarch64-linux support
Date: Wed, 25 Nov 2026 11:37:30 +0000
Message-ID: <593010.patch.a31751dc8312@nixpkgs.nixlore.dev>
In-Reply-To: <593010@nixpkgs.nixlore.dev>
References: <593010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593010/commits/a31751dc83127ff8fe5cc8351d0f3e79d1eb91f1
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-hifi/electron.nix | 56 +++++++++++++++----------
 pkgs/by-name/ti/tidal-hifi/package.nix  | 50 ++++++++++++----------
 2 files changed, 64 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/ti/tidal-hifi/electron.nix b/pkgs/by-name/ti/tidal-hifi/electron.nix
index b3ef53895815..bc6186157da8 100644
--- a/pkgs/by-name/ti/tidal-hifi/electron.nix
+++ b/pkgs/by-name/ti/tidal-hifi/electron.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   fetchzip,
   lib,
 }:
@@ -9,26 +10,39 @@ let
      for the expected version
   */
   version = "44.5.1";
-in
-(fetchzip {
-  url = "https://github.com/castlabs/electron-releases/releases/download/v${version}+wvcus/electron-v${version}+wvcus-linux-x64.zip";
-  hash = "sha256-MkMxqKgTHW5VyrsHRHMHRhA3iO9JXW6+yQ6+cnRfHRQ=";
-  stripRoot = false;
 
-}).overrideAttrs
-  (
-    final: _: {
-      name = "castlabs-electron-${version}";
-      inherit version;
-      pname = "castlabs-electron";
-      passthru = {
-        dist = final.finalPackage.outPath;
-        src = final.finalPackage;
-      };
+  sources = {
+    x86_64-linux = fetchzip {
+      url = "https://github.com/castlabs/electron-releases/releases/download/v${version}+wvcus/electron-v${version}+wvcus-linux-x64.zip";
+      hash = "sha256-MkMxqKgTHW5VyrsHRHMHRhA3iO9JXW6+yQ6+cnRfHRQ=";
+      stripRoot = false;
+    };
+    aarch64-linux = fetchzip {
+      url = "https://github.com/castlabs/electron-releases/releases/download/v${version}+wvcus/electron-v${version}+wvcus-linux-arm64.zip";
+      hash = "sha256-pJIMj22Xef+A5Zrg7RAHlk62RN+nMEHK5P46ZlL+ekg=";
+      stripRoot = false;
+    };
+  };
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+src.overrideAttrs (
+  final: _: {
+    name = "castlabs-electron-${version}";
+    inherit version;
+    pname = "castlabs-electron";
+    passthru = {
+      inherit sources;
+      dist = final.finalPackage.outPath;
+      src = final.finalPackage;
+    };
 
-      meta = {
-        license = lib.licenses.unfreeRedistributable;
-        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      };
-    }
-  )
+    meta = {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = builtins.attrNames sources;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  }
+)
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 2b18130d6e83..112436ca2604 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -151,17 +151,21 @@ buildNpmPackage (finalAttrs: {
 
   dontWrapGApps = true;
 
-  installPhase = ''
-    runHook preInstall
+  installPhase =
+    let
+      appDir = if stdenv.hostPlatform.isAarch64 then "linux-arm64-unpacked" else "linux-unpacked";
+    in
+    ''
+      runHook preInstall
 
-    for i in 16 22 24 32 48 64 128 256 384; do
-      install -Dm644 "assets/icons/$i"x"$i.png" "$out/share/icons/hicolor/$i"x"$i/apps/tidal-hifi.png"
-    done
+      for i in 16 22 24 32 48 64 128 256 384; do
+        install -Dm644 "assets/icons/$i"x"$i.png" "$out/share/icons/hicolor/$i"x"$i/apps/tidal-hifi.png"
+      done
 
-    mv dist/linux-unpacked "$out/share/tidal-hifi"
+      mv dist/${appDir} "$out/share/tidal-hifi"
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   # see: pkgs/development/tools/electron/binary/generic.nix
   postFixup = ''
@@ -171,16 +175,19 @@ buildNpmPackage (finalAttrs: {
       $out/share/tidal-hifi/tidal-hifi \
       $out/share/tidal-hifi/chrome_crashpad_handler
 
-    # patch libANGLE
-    patchelf \
-      --set-rpath "${
-        lib.makeLibraryPath [
-          libGL
-          pciutils
-          vulkan-loader
-        ]
-      }" \
-      $out/share/tidal-hifi/lib*GL*
+    # patch libANGLE, if present (arm64 doesn't have it)
+    for lib in "$out"/share/tidal-hifi/lib*GL*; do
+      [ -e "$lib" ] || continue
+      patchelf \
+        --set-rpath "${
+          lib.makeLibraryPath [
+            libGL
+            pciutils
+            vulkan-loader
+          ]
+        }" \
+        "$lib"
+    done
 
     # replace bundled vulkan-loader
     ln -sf -t "$out/share/tidal-hifi" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
@@ -221,9 +228,10 @@ buildNpmPackage (finalAttrs: {
       gerg-l
       spikespaz
     ];
-    # `castlabs-electron` doesn't have a distribution for `aarch64-linux`.
-    # See: <https://github.com/castlabs/electron-releases/issues/198>
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     mainProgram = "tidal-hifi";
   };
 })
