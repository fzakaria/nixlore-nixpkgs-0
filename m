From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] folia-major: build the darwin desktop click guard
Date: Sat, 31 Oct 2026 20:47:41 +0000
Message-ID: <581532.patch.a54661522713@nixpkgs.nixlore.dev>
In-Reply-To: <581532@nixpkgs.nixlore.dev>
References: <581532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581532/commits/a546615227133589c1b578b49f289e10d01ee4eb
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../fo/folia-major/folia-click-guard.nix      | 49 +++++++++++++++++++
 pkgs/by-name/fo/folia-major/package.nix       |  4 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fo/folia-major/folia-click-guard.nix

diff --git a/pkgs/by-name/fo/folia-major/folia-click-guard.nix b/pkgs/by-name/fo/folia-major/folia-click-guard.nix
new file mode 100644
index 000000000000..7fd4bc057378
--- /dev/null
+++ b/pkgs/by-name/fo/folia-major/folia-click-guard.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  swift,
+
+  version,
+  src,
+  meta,
+}:
+
+# macOS wallpaper click guard, upstream builds it in packaging/macos/build-desktop-click-guard.mjs
+stdenv.mkDerivation (finalAttrs: {
+  pname = "folia-click-guard";
+  inherit version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/packaging/macos/desktop-click-guard";
+
+  nativeBuildInputs = [ swift ];
+
+  buildPhase = ''
+    runHook preBuild
+    # the default module cache under /var/folders is not writable in the sandbox
+    swiftc -O -emit-library -module-name FoliaClickGuard \
+      -module-cache-path "$NIX_BUILD_TOP/module-cache" \
+      -target ${stdenv.hostPlatform.swift.triple} \
+      ClickGuard.swift -o libfolia_click_guard.dylib
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 libfolia_click_guard.dylib -t $out/lib
+    runHook postInstall
+  '';
+
+  meta =
+    removeAttrs meta [
+      "mainProgram"
+      "sourceProvenance"
+    ]
+    // {
+      description = "Stage Manager click guard for the macOS wallpaper mode of Folia";
+      homepage = "https://github.com/chthollyphile/folia-major/tree/${finalAttrs.src.tag}/packaging/macos/desktop-click-guard";
+      platforms = lib.platforms.darwin;
+    };
+})
diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index a353e6b0cd71..33efe66ae568 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -83,6 +83,9 @@ buildNpmPackage (finalAttrs: {
     find node_modules/@lox-audioserver/node-librespot/prebuilds -mindepth 1 -maxdepth 1 \
       ! -name darwin-${arch} -exec rm -r {} +
     magick build/icon.png build/icon.icns
+
+    mkdir -p build/mac-helper/darwin-${arch}
+    ln -s ${finalAttrs.passthru.folia-click-guard}/lib/* build/mac-helper/darwin-${arch}/
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # autoPatchelf cannot satisfy the musl variant
@@ -150,6 +153,7 @@ buildNpmPackage (finalAttrs: {
       inherit (finalAttrs) version src meta;
       inherit (finalAttrs.passthru) sources;
     };
+    folia-click-guard = callPackage ./folia-click-guard.nix { inherit (finalAttrs) version src meta; };
     # Linux wallpaper mode, upstream builds it in packaging/linux/build-windowtolayer.mjs
     windowtolayer = windowtolayer.overrideAttrs (old: {
       inherit (finalAttrs.passthru.sources.windowtolayer) version cargoHash;
