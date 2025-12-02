From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] voicevox-core: 0.15.9 -> 0.16.1
Date: Tue, 02 Dec 2025 12:31:13 +0000
Message-ID: <467103.patch.2111a7a1ce29@nixpkgs.nixlore.dev>
In-Reply-To: <467103@nixpkgs.nixlore.dev>
References: <467103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467103/commits/2111a7a1ce297d030df7a5f6a0b05a83f979b7e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84eb8e984fd4f1bfb6b76ce07295489dc5a3eb17)
---
 pkgs/by-name/vo/voicevox-core/onnxruntime.nix |  73 ++++++++++
 pkgs/by-name/vo/voicevox-core/openjtalk.patch |  12 ++
 pkgs/by-name/vo/voicevox-core/package.nix     | 135 ++++++++++--------
 pkgs/by-name/vo/voicevox-engine/package.nix   |   2 +-
 4 files changed, 165 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/vo/voicevox-core/onnxruntime.nix
 create mode 100644 pkgs/by-name/vo/voicevox-core/openjtalk.patch

diff --git a/pkgs/by-name/vo/voicevox-core/onnxruntime.nix b/pkgs/by-name/vo/voicevox-core/onnxruntime.nix
new file mode 100644
index 000000000000..86e3afabdf0a
--- /dev/null
+++ b/pkgs/by-name/vo/voicevox-core/onnxruntime.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "voicevox-onnxruntime";
+  version = "1.17.3";
+
+  src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp -r ./lib "$out/lib"
+
+    runHook postInstall
+  '';
+
+  passthru.sources =
+    let
+      # Note: Only the prebuilt binaries are able to decrypt the encrypted voice models
+      fetchArtifact =
+        { id, hash }:
+        fetchurl {
+          url = "https://github.com/VOICEVOX/onnxruntime-builder/releases/download/voicevox_onnxruntime-${finalAttrs.version}/voicevox_onnxruntime-${id}-${finalAttrs.version}.tgz";
+          inherit hash;
+        };
+    in
+    {
+      "x86_64-linux" = fetchArtifact {
+        id = "linux-x64";
+        hash = "sha256-crUof91I3IM6mSn26eOCbnk7VM4SAhgb6T9jgjoiL1g=";
+      };
+      "aarch64-linux" = fetchArtifact {
+        id = "linux-arm64";
+        hash = "sha256-J27twAe2lDJPWbw1ws+QQXJOt4ZghDemSfCW7eo5Q6k=";
+      };
+      "x86_64-darwin" = fetchArtifact {
+        id = "osx-x86_64";
+        hash = "sha256-We3IYCUtu39kzC63K9SykEpt98NfM9yAgkNbnxWlBd8=";
+      };
+      "aarch64-darwin" = fetchArtifact {
+        id = "osx-arm64";
+        hash = "sha256-ltfqGSigoVSFSS03YhOH31D0CnkuKmgX1N9z7NGFcfI=";
+      };
+    };
+
+  meta = {
+    license = with lib.licenses; [
+      mit
+      {
+        name = "VOICEVOX ONNX Runtime Terms of Use";
+        url = "https://github.com/VOICEVOX/voicevox_resource/blob/main/onnxruntime/README.md";
+        free = false;
+        redistributable = true;
+      }
+    ];
+    maintainers = with lib.maintainers; [
+      tomasajt
+      eljamm
+    ];
+    platforms = lib.attrNames finalAttrs.passthru.sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/vo/voicevox-core/openjtalk.patch b/pkgs/by-name/vo/voicevox-core/openjtalk.patch
new file mode 100644
index 000000000000..c35ca5705574
--- /dev/null
+++ b/pkgs/by-name/vo/voicevox-core/openjtalk.patch
@@ -0,0 +1,12 @@
+diff --git a/build.rs b/build.rs
+index 3f1b971..72f722f 100644
+--- a/build.rs
++++ b/build.rs
+@@ -6,6 +6,7 @@ use std::{
+ };
+ fn main() {
+     let mut cmake_conf = cmake::Config::new("open_jtalk");
++    cmake_conf.define("FETCHCONTENT_SOURCE_DIR_OPENJTALK", "@openjtalk_src@");
+     let target = env::var("TARGET").unwrap();
+     let mut include_dirs: Vec<PathBuf> = Vec::new();
+     let cmake_conf = if target.starts_with("i686") {
diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
index be6f1e0801b7..e1183989addd 100644
--- a/pkgs/by-name/vo/voicevox-core/package.nix
+++ b/pkgs/by-name/vo/voicevox-core/package.nix
@@ -1,81 +1,104 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  unzip,
-  autoPatchelfHook,
+  callPackage,
+  runCommand,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  python3,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  openjtalk-src = fetchFromGitHub {
+    owner = "VOICEVOX";
+    repo = "open_jtalk";
+    rev = "1.11"; # this is actually a branch. why?
+    hash = "sha256-SBLdQ8D62QgktI8eI6eSNzdYt5PmGo6ZUCKxd01Z8UE=";
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voicevox-core";
-  version = "0.15.9";
+  version = "0.16.1";
+  modelVersion = "0.16.0";
 
-  src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};
+  src = fetchFromGitHub {
+    owner = "VOICEVOX";
+    repo = "voicevox_core";
+    tag = finalAttrs.version;
+    hash = "sha256-LCczOvU4NzHXoHp3QN5TzJkr1oSJP+V8JYQHLH0ObWQ=";
+  };
 
-  nativeBuildInputs = [ unzip ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  cargoHash = "sha256-VQSIR120aDxZAlELXP/pJp2P+29aJ/EFjmqn4Unax58=";
 
-  buildInputs = [ stdenv.cc.cc.lib ];
+  postPatch = ''
+    cp -r --no-preserve=all ${openjtalk-src} ./openjtalk
+    substitute ${./openjtalk.patch} ./openjtalk.patch \
+      --replace-fail "@openjtalk_src@" "$(pwd)/openjtalk"
+    patch -d $cargoDepsCopy/open_jtalk-sys-* -p1 < ./openjtalk.patch
+  '';
 
-  installPhase = ''
-    runHook preInstall
+  cargoBuildFlags = [ "-p voicevox_core_c_api" ];
 
-    install -Dm755 libonnxruntime.* libvoicevox_core.* -t $out/lib
-    install -Dm644 model/* -t $out/lib/model
-    install -Dm644 *.h -t $out/include
-    install -Dm644 README.txt -t $out/share/doc/voicevox-core
+  # don't link onnxruntime directly
+  buildFeatures = [ "load-onnxruntime" ];
 
-    runHook postInstall
-  '';
+  # setting this to anything disables trying to download onnxruntime
+  env.ORT_LIB_LOCATION = "dummy";
+
+  nativeBuildInputs = [ cmake ];
+
+  doCheck = false;
+
+  passthru.voicevox-onnxruntime = callPackage ./onnxruntime.nix { };
+
+  passthru.models = stdenv.mkDerivation {
+    pname = "voicevox-models";
+    version = finalAttrs.modelVersion;
 
-  # When updating, run the following command to fetch all FODs:
-  # nix-build -A voicevox-core.sources --keep-going
-  passthru.sources =
-    let
-      # Note: Only the prebuilt binaries are able to decrypt the encrypted voice models
-      fetchCoreArtifact =
-        { id, hash }:
-        fetchurl {
-          url = "https://github.com/VOICEVOX/voicevox_core/releases/download/${finalAttrs.version}/voicevox_core-${id}-cpu-${finalAttrs.version}.zip";
-          inherit hash;
-        };
-    in
-    {
-      "x86_64-linux" = fetchCoreArtifact {
-        id = "linux-x64";
-        hash = "sha256-dEikEQcGL6h59nTxY833XGBawUjceq8NxIUVhRdQ2I8=";
-      };
-      "aarch64-linux" = fetchCoreArtifact {
-        id = "linux-arm64";
-        hash = "sha256-92aZEb2bz7xXA4uSo3lWy/cApr88I+yNqDlAWo6nFpg=";
-      };
-      "x86_64-darwin" = fetchCoreArtifact {
-        id = "osx-x64";
-        hash = "sha256-/5MghfgI8wup+o+eYMgcjI9Mjkjt1NPuN0x3JnqAlxg=";
-      };
-      "aarch64-darwin" = fetchCoreArtifact {
-        id = "osx-arm64";
-        hash = "sha256-UrgI4dy/VQCLZ/gyMX0D0YPabtw3IA76CpjLmbFLQeY=";
-      };
+    src = fetchFromGitHub {
+      owner = "VOICEVOX";
+      repo = "voicevox_vvm";
+      tag = finalAttrs.modelVersion;
+      hash = "sha256-c8tTiNsXkSnEFYUtL+Q3ApZRasJVSKSBjsdsJ8wpJ+A=";
     };
 
+    nativeBuildInputs = [ python3 ];
+
+    installPhase = ''
+      runHook preInstall
+
+      # convert multipart zip archive into single file
+      python scripts/merge_vvm.py
+      mkdir -p "$out"
+      cp vvms/* "$out"
+
+      runHook postInstall
+    '';
+  };
+
+  passthru.wrapped = runCommand "voicevox-core-${finalAttrs.version}-wrapped" { } (
+    ''
+      mkdir -p "$out"/lib
+      cp ${finalAttrs.finalPackage}/lib/* "$out"/lib
+      chmod -R +w "$out/lib"
+      ln -s ${finalAttrs.passthru.voicevox-onnxruntime}/lib/* "$out"/lib
+      ln -s ${finalAttrs.passthru.models} "$out"/lib/model
+    ''
+    # allow loading sibling onnxruntime library
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath '$ORIGIN' "$out"/lib/libvoicevox_core*
+    ''
+  );
+
   meta = {
     changelog = "https://github.com/VOICEVOX/voicevox_core/releases/tag/${finalAttrs.version}";
     description = "Core library for the VOICEVOX speech synthesis software";
     homepage = "https://github.com/VOICEVOX/voicevox_core";
-    license = with lib.licenses; [
-      mit
-      {
-        name = "VOICEVOX Core Library Terms of Use";
-        url = "https://github.com/VOICEVOX/voicevox_resource/blob/main/core/README.md";
-        free = false;
-        redistributable = true;
-      }
-    ];
+    license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [
       tomasajt
       eljamm
     ];
-    platforms = lib.attrNames finalAttrs.passthru.sources;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
index 9bf523418e67..c500e8b122e6 100644
--- a/pkgs/by-name/vo/voicevox-engine/package.nix
+++ b/pkgs/by-name/vo/voicevox-engine/package.nix
@@ -73,7 +73,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   makeWrapperArgs = [
-    ''--add-flags "--voicelib_dir=${voicevox-core}/lib"''
+    ''--add-flags "--voicelib_dir=${voicevox-core.wrapped}/lib"''
   ];
 
   preCheck = ''
