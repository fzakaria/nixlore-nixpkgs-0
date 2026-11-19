From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.22.2 -> 19.0.0
Date: Thu, 19 Nov 2026 04:06:37 +0000
Message-ID: <590215.patch.caa906b61634@nixpkgs.nixlore.dev>
In-Reply-To: <590215@nixpkgs.nixlore.dev>
References: <590215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590215/commits/caa906b61634a3ac135e47bb2d0359d28ca29c84
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.0.0
---
 pkgs/by-name/om/omp/package.nix | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 08700c28b34c..5144737f01e9 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -34,7 +34,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.22.2";
+  version = "19.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kTiPoeS3hYBrjnzTvDRfWeWkqI8ruKslaDcARjEZPeE=";
+    hash = "sha256-/yL4l34pfboulZOlsnetYFQHtJk3jPNbVluWtZXNbOY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-EHWsc+MBqqd6ynnLFAupBpBC8dS83KYLgV3MDxuLIeU=";
+    hash = "sha256-LZanuUcT1xHqNZ+1MIFmTEB+oOFZFmOefn/uKMLxMwM=";
   };
 
   postPatch = ''
@@ -60,10 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Cargo.toml \
       --replace-fail 'rust-version = "1.101"' 'rust-version = "1.99"'
 
-    substituteInPlace crates/pi-shell/src/bash/vm/proc.rs \
+    substituteInPlace crates/shell/src/bash/vm/proc.rs \
       --replace-fail 'pub const fn has_work(&self)' 'pub fn has_work(&self)'
 
-    substituteInPlace crates/pi-natives/src/desktop/macos/session.rs \
+    substituteInPlace crates/natives/src/desktop/macos/session.rs \
       --replace-fail \
         'displays_asleep(selector, &online_displays(), CGDisplayIsAsleep)' \
         'displays_asleep(selector, &online_displays(), |id| CGDisplayIsAsleep(id))'
@@ -131,8 +131,15 @@ stdenv.mkDerivation (finalAttrs: {
     oniguruma
     zstd
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ]
-  ++ lib.optionals pipewireSupport [ pipewire ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+
+  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux (
+    [
+      "${lib.getLib libpulseaudio}/lib"
+      "${lib.getLib alsa-lib}/lib"
+    ]
+    ++ lib.optionals pipewireSupport [ "${lib.getLib pipewire}/lib" ]
+  );
 
   dontStrip = true;
 
@@ -152,8 +159,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    echo "Building pi-natives"
-    cargo build --release -p pi-natives ${lib.optionalString pipewireSupport "--features wayland-pipewire"}
+    echo "Building omp-natives"
+    cargo build --release -p omp-natives
     install -Dm755 "target/release/libpi_natives${stdenv.hostPlatform.extensions.sharedLibrary}" \
       "packages/natives/native/${addonName}"
     bun scripts/stamp-native-version.ts \
@@ -163,13 +170,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       autoPatchelf -- "packages/natives/native/${addonName}"
-      patchelf --add-rpath "${
-        lib.makeLibraryPath [
-          libpulseaudio
-          alsa-lib
-        ]
-      }" \
-        "packages/natives/native/${addonName}"
     ''}
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
       signIfRequired "packages/natives/native/${addonName}"
