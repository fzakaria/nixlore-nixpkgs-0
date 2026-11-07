From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.40.0 -> 0.42.0
Date: Sat, 07 Nov 2026 13:05:27 +0000
Message-ID: <584473.patch.c23ad009c4ec@nixpkgs.nixlore.dev>
In-Reply-To: <584473@nixpkgs.nixlore.dev>
References: <584473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584473/commits/c23ad009c4ec2e9a592cf759c3fb18e158f15b0e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.40.0...0.42.0

Changelog: https://github.com/rerun-io/rerun/blob/0.42.0/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/rerun/package.nix             | 48 +++++++++++++------
 .../python-modules/rerun-notebook/default.nix |  2 +-
 .../python-modules/rerun-sdk/default.nix      |  7 +++
 3 files changed, 41 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index e3f28f434ce5..5a0d3703dafb 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -6,13 +6,14 @@
   arrow-cpp,
 
   # nativeBuildInputs
-  binaryen,
   lld,
   llvmPackages,
   pkg-config,
   protobuf,
+  python3,
   rustfmt,
   nasm,
+  wasm-bindgen-cli_0_2_129,
 
   # buildInputs
   freetype,
@@ -41,7 +42,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.40.0";
+  version = "0.42.0";
 
   __structuredAttrs = true;
 
@@ -54,16 +55,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-9IeWd2MsSKMabB6/mrlKGcMUjMUXXuWiEII7L85UkE0=";
+    hash = "sha256-9/6EHSYClMGvJHqKzEys7eylPJCm0Xv1mRsMmyPgdP0=";
   };
 
-  # The path in `build.rs` is wrong for some reason, so we patch it to make the passthru tests work
-  postPatch = ''
-    substituteInPlace rerun_py/build.rs \
-      --replace-fail '"rerun_sdk/rerun_cli/rerun"' '"rerun_sdk/rerun"'
-  '';
-
-  cargoHash = "sha256-AI6gNaiKN/1KYm+p9keXp/En8oFLMsDPerigEv8AvQA=";
+  postPatch =
+    # The path in `build.rs` is wrong for some reason, so we patch it to make the passthru tests work
+    ''
+      substituteInPlace rerun_py/build.rs \
+        --replace-fail \
+          '"rerun_sdk/rerun_cli/rerun"' \
+          '"rerun_sdk/rerun"'
+    ''
+    # cargo-auditable forwards `--config` to a `cargo metadata` call that runs from a different
+    # directory, where the relative path doesn't resolve. Use an absolute path instead.
+    + ''
+      substituteInPlace scripts/build_web_viewer.py \
+        --replace-fail \
+          '"--config=.cargo/config.toml",' \
+          'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
+    '';
+
+  cargoHash = "sha256-qKGcGg0GFheV2DF5nKVAIFVpSdo63EsCOQb3QLZQuUw=";
 
   cargoBuildFlags = [
     "--package"
@@ -87,7 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # When web_viewer is compiled, the wasm webviewer first needs to be built
   # If this doesn't exist, the build will fail. More information: https://github.com/rerun-io/rerun/issues/6028
-  # The command is taken from https://github.com/rerun-io/rerun/blob/dd025f1384f9944d785d0fb75ca4ca1cd1792f17/pixi.toml#L198C72-L198C187
+  # The command is taken from https://github.com/rerun-io/rerun/blob/0.42.0/pixi.toml#L231
   # Note that cargoBuildFeatures reference what buildFeatures is set to in stdenv.mkDerivation,
   # so that user can easily create an overlay to set cargoBuildFeatures to what he needs
   preBuild = ''
@@ -98,22 +110,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
       echo "Building the wasm web viewer for rerun's web_viewer feature"
       # `--features` replaces re_viewer's default web features (`analytics,default_web`).
       # Always pass it (even empty) so that analytics does not get enabled.
-      cargo run -p re_dev_tools -- build-web-viewer --features "$buildWebViewerFeaturesJoined" --release -g
+      # The cargo setup hook exports `ZSTD_SYS_USE_PKG_CONFIG`, but pkg-config can't provide zstd
+      # for wasm32-unknown-unknown. Unset it so that zstd-sys builds its vendored copy instead.
+      env -u ZSTD_SYS_USE_PKG_CONFIG \
+        python3 scripts/build_web_viewer.py --features "$buildWebViewerFeaturesJoined" --release -g
     else
       echo "web_viewer feature not enabled, skipping web viewer build."
     fi
   '';
 
   nativeBuildInputs = [
-    (lib.getBin binaryen) # wasm-opt
-
     # @SomeoneSerge: Upstream suggests `mold`, but I didn't get it to work
     lld
 
     pkg-config
     protobuf
+    python3
     rustfmt
     nasm
+    wasm-bindgen-cli_0_2_129
   ];
 
   # NOTE: Without setting these environment variables the web-viewer
@@ -132,7 +147,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     in
     {
       CC_wasm32_unknown_unknown = lib.getExe clang-unwrapped;
-      CFLAGS_wasm32_unknown_unknown = "-isystem ${includeDir} -resource-dir ${resourceDir}";
+      CFLAGS_wasm32_unknown_unknown = toString [
+        "-isystem ${includeDir}"
+        "-resource-dir ${resourceDir}"
+      ];
     };
 
   buildInputs = [
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 903b93ee2d16..66b1c58a3dce 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-CSy6mVZyvs6u03OAo4il9uW69jla+IjSqaK0/yn0Jqw=";
+    hash = "sha256-5e4TdG0g5J136W2uvTBL6TQPD3tKRmsNuwmAUbIpQao=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index 09cc1185f8b3..de32cdcdb4fb 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -78,12 +78,18 @@ buildPythonPackage {
     '';
 
   nativeBuildInputs = [
+    pkgs.pkg-config
     pkgs.protobuf # for protoc
     rerun
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [
+    # zstd-sys is told to use the system zstd by the cargo setup hook (`ZSTD_SYS_USE_PKG_CONFIG`)
+    pkgs.zstd
+  ];
+
   dependencies = [
     attrs
     numpy
@@ -135,6 +141,7 @@ buildPythonPackage {
 
     # ConnectionError: Connection: connecting to server: transport error
     "test_batch_shape"
+    "test_catalog_client_accepts_http_url"
     "test_isolated_streams"
     "test_roundtrip_parity"
     "test_send_dataframe_roundtrip"
