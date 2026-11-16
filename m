From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: use `bun install --offline`
Date: Mon, 16 Nov 2026 13:56:45 +0000
Message-ID: <589032.patch.c3b6c92ddc04@nixpkgs.nixlore.dev>
In-Reply-To: <589032@nixpkgs.nixlore.dev>
References: <589032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589032/commits/c3b6c92ddc04ab33e55e547b125ba41753cc9356
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix |  18 +++-
 pkgs/by-name/op/opencode/package.nix         | 102 ++++++++-----------
 2 files changed, 58 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index bbc96ec82d56..9a7d0727263f 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -14,6 +14,7 @@
   stdenv,
   stdenvNoCC,
   writableTmpDirAsHomeHook,
+  zstd,
 
   commandLineArgs ? "",
 }:
@@ -26,8 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   inherit (opencode)
     version
     src
-    node_modules
-    patches
+    bunDeps
     ;
 
   __structuredAttrs = true;
@@ -65,6 +65,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     nodejs # for patchShebangs node_modules
     makeBinaryWrapper
     writableTmpDirAsHomeHook
+    zstd
   ]
   ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
     actool
@@ -90,7 +91,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
 
-    cp -R "$node_modules"/. .
+    export BUN_INSTALL_CACHE_DIR="$(mktemp -d)"
+    tar --zstd --no-same-owner \
+      -xf "$bunDeps/bun-cache.tar.zst" \
+      -C "$BUN_INSTALL_CACHE_DIR"
+    bun install \
+      --filter './' \
+      --filter './packages/app' \
+      --filter './packages/cli' \
+      --filter './packages/desktop' \
+      --offline \
+      --frozen-lockfile \
+      --ignore-scripts
     patchShebangs node_modules
     patchShebangs packages/*/node_modules
 
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index b73213d2903c..8623b9f5aaaf 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -15,25 +15,19 @@
   versionCheckHook,
   wayland,
   writableTmpDirAsHomeHook,
+  zstd,
 }:
 let
-  node_modules =
-    finalAttrs:
-    let
-      # opencode runs on Linux and Darwin only (see meta.platforms), but
-      # "--os=*" installs every other platform's prebuilts as well: 1.61 GiB of
-      # them on Linux (Darwin binaries plus win32/android/freebsd/aix/...) and
-      # 2.68 GiB on Darwin at 2.4.1. That is what put the 2.2.6 output over
-      # Hydra's ~4 GiB limit, which is why it reached no binary cache at all
-      # (NixOS/nixpkgs#585600). Every CPU variant is still installed, so the
-      # output stays byte-identical across architectures of one OS and the
-      # per-OS outputHash below still covers all of them; a cross build of
-      # either OS gets the target's prebuilts from --cpu="*" too.
-      installOs = if stdenv.hostPlatform.isDarwin then "darwin" else "linux";
-    in
+  fetchBunDeps =
+    {
+      pname,
+      src,
+      version,
+      hash ? lib.fakeHash,
+    }:
     stdenv.mkDerivation {
-      pname = "${finalAttrs.pname}-node_modules";
-      inherit (finalAttrs) version src;
+      pname = "${pname}-bun-deps";
+      inherit version src;
 
       __structuredAttrs = true;
       strictDeps = true;
@@ -46,6 +40,7 @@ let
       nativeBuildInputs = [
         bun
         writableTmpDirAsHomeHook
+        zstd
       ];
 
       dontConfigure = true;
@@ -53,51 +48,24 @@ let
       buildPhase = ''
         runHook preBuild
 
-        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-        bun install \
-          --cpu="*" \
-          --filter './' \
-          --filter './packages/cli' \
-          --filter './packages/desktop' \
-          --filter './packages/app' \
-          --frozen-lockfile \
-          --ignore-scripts \
-          --no-progress \
-          --os="${installOs}"
-
-        bun --bun ./nix/scripts/canonicalize-node-modules.ts
-        bun --bun ./nix/scripts/normalize-bun-binaries.ts
-
-        runHook postBuild
-      '';
-
-      installPhase = ''
-        runHook preInstall
+        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)/bun-cache
+        bun pm fetch --os='*' --cpu='*' --libc='*'
+        find "$BUN_INSTALL_CACHE_DIR" -mindepth 2 -maxdepth 3 -type l -delete
+        find "$BUN_INSTALL_CACHE_DIR" -mindepth 1 -maxdepth 2 -type d -empty -delete
 
         mkdir -p $out
-        find . -type d -name node_modules -exec cp -R --parents {} $out \;
+        LC_ALL=C tar \
+          --sort=name \
+          --mtime="@$SOURCE_DATE_EPOCH" \
+          --owner=0 --group=0 --numeric-owner \
+          --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
+          --zstd -cf $out/bun-cache.tar.zst \
+          -C "$BUN_INSTALL_CACHE_DIR" .
 
-        # electron-winstaller and @electron/windows-sign vendor Windows
-        # executables in their tarballs, so --os does not drop them. opencode
-        # targets Linux and Darwin only (see meta.platforms) and never executes
-        # them, so dropping them keeps the output reproducible on hosts whose
-        # security endpoint agents scan the store, and removes the vulnerable
-        # 7z-*.exe that will be quarantined.
-        find $out -type f -name '*.exe' -delete
-
-        runHook postInstall
+        runHook postBuild
       '';
 
-      # NOTE: Required else we get errors that our fixed-output derivation references store paths
-      dontFixup = true;
-
-      outputHash =
-        if stdenv.hostPlatform.isLinux then
-          "sha256-q3pemJYjyP+n7zkOZt7jPHy5or7G4uutAvBjjD3lKw8="
-        else if stdenv.hostPlatform.isDarwin then
-          "sha256-o6JmQHo0vPUBdTmC4Fg/VdF+ao+J6Y85ynQQjxYF0a8="
-        else
-          throw "Unsupported platform";
+      outputHash = hash;
       outputHashMode = "recursive";
     };
 in
@@ -129,7 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail 'import { format } from "prettier"' 'const format = (s: string) => JSON.stringify(JSON.parse(s), null, 2)'
     '';
 
-  node_modules = node_modules finalAttrs;
+  bunDeps = fetchBunDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-y19IvIqn+hOXavpWOqoYH7v9nMOAesw4vLFhaF2anzw=";
+  };
 
   nativeBuildInputs = [
     bun
@@ -137,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
     nodejs
     writableTmpDirAsHomeHook
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
@@ -153,7 +125,19 @@ stdenv.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
 
-    cp -R "$node_modules"/. .
+    export BUN_INSTALL_CACHE_DIR="$(mktemp -d)"
+    tar --zstd --no-same-owner \
+      -xf "$bunDeps/bun-cache.tar.zst" \
+      -C "$BUN_INSTALL_CACHE_DIR"
+
+    bun install \
+      --filter './' \
+      --filter './packages/app' \
+      --filter './packages/cli' \
+      --filter './packages/desktop' \
+      --offline \
+      --frozen-lockfile \
+      --ignore-scripts
     patchShebangs node_modules
     patchShebangs packages/*/node_modules
 
@@ -234,7 +218,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
-        "node_modules"
+        "bunDeps"
       ];
     };
   };
