From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxtype: 1.0.1 -> 1.1.0
Date: Wed, 07 Oct 2026 11:47:57 +0000
Message-ID: <571285.patch.85acf3092ee2@nixpkgs.nixlore.dev>
In-Reply-To: <571285@nixpkgs.nixlore.dev>
References: <571285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571285/commits/85acf3092ee2a86e0a9b77eb7aa7d4e3add5d655
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/peteonrails/voxtype/releases/tag/v1.1.0

The lock file pins openvino-genai to a git fork whose openvino-sys crate
has a submodule with a symlink loop, which fetchCargoVendor cannot copy.
The fork is only needed for the openvino-whisper feature, which is not
built here, so resolve those crates from crates.io.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../openvino-genai-from-crates-io.patch       | 64 +++++++++++++++++++
 pkgs/by-name/vo/voxtype/package.nix           | 12 +++-
 2 files changed, 73 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/vo/voxtype/openvino-genai-from-crates-io.patch

diff --git a/pkgs/by-name/vo/voxtype/openvino-genai-from-crates-io.patch b/pkgs/by-name/vo/voxtype/openvino-genai-from-crates-io.patch
new file mode 100644
index 000000000000..f56c1ecf3037
--- /dev/null
+++ b/pkgs/by-name/vo/voxtype/openvino-genai-from-crates-io.patch
@@ -0,0 +1,64 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index bc6108d..04dec57 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -3884,7 +3884,8 @@ dependencies = [
+ [[package]]
+ name = "openvino-finder"
+ version = "0.11.0"
+-source = "git+https://github.com/voxtype/openvino-rs?branch=whisper-pipeline-with-properties#8109638cfc78eb16953316627bf194d59ca521ab"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "a527e1414732f5bcad520b9febf29fd92ef4bba100588b4591cba8370ab6cbda"
+ dependencies = [
+  "cfg-if",
+  "log",
+@@ -3893,7 +3894,8 @@ dependencies = [
+ [[package]]
+ name = "openvino-genai"
+ version = "0.11.0"
+-source = "git+https://github.com/voxtype/openvino-rs?branch=whisper-pipeline-with-properties#8109638cfc78eb16953316627bf194d59ca521ab"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "58748dc7c7eb98f2706152eb9e3ce0f4023359e54a9607656d653f8b7af689a8"
+ dependencies = [
+  "openvino-finder",
+  "openvino-genai-sys",
+@@ -3902,7 +3904,8 @@ dependencies = [
+ [[package]]
+ name = "openvino-genai-sys"
+ version = "0.11.0"
+-source = "git+https://github.com/voxtype/openvino-rs?branch=whisper-pipeline-with-properties#8109638cfc78eb16953316627bf194d59ca521ab"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "ce904847ba3b9328e412dd95741e432f75db3177e21742f80b22eb9dcef4cafe"
+ dependencies = [
+  "env_logger",
+  "libloading 0.8.9",
+@@ -3913,7 +3916,8 @@ dependencies = [
+ [[package]]
+ name = "openvino-sys"
+ version = "0.11.0"
+-source = "git+https://github.com/voxtype/openvino-rs?branch=whisper-pipeline-with-properties#8109638cfc78eb16953316627bf194d59ca521ab"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "637459f74d22a7bb772af9d3a5df61c88608d8daaa6fefe950849c7aabf891c3"
+ dependencies = [
+  "env_logger",
+  "libloading 0.8.9",
+diff --git a/Cargo.toml b/Cargo.toml
+index 05a6262..e76859c 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -331,15 +331,3 @@ path = "src/bin/voxtype_mirror_registry.rs"
+ [[example]]
+ name = "inspect_cohere_onnx"
+ required-features = ["cohere"]
+-
+-# TEMPORARY: openvino-genai 0.11.0's WhisperPipeline has no way to pass
+-# device properties (CACHE_DIR etc.), unlike LlmPipeline/VlmPipeline in
+-# the same crate which already expose with_properties(). Pinned to a
+-# voxtype-org mirror of the fork branch that adds the same method for
+-# Whisper (upstream review pending at
+-# https://github.com/intel/openvino-rs/pull/196); mirrored so source
+-# builds don't depend on an individual's fork staying available.
+-# Drop this patch (and bump the openvino-genai version requirement above
+-# if needed) once that PR merges and ships in a crates.io release.
+-[patch.crates-io]
+-openvino-genai = { git = "https://github.com/voxtype/openvino-rs", branch = "whisper-pipeline-with-properties" }
diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 89f707c104a5..4d1b6de9f8d8 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -56,7 +56,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voxtype";
-  version = "1.0.1";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -64,10 +64,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "peteonrails";
     repo = "voxtype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OT0tVSi9x3U7NwgZU00mojXk3RRWxuFoezpdSknLmmU=";
+    hash = "sha256-zw7Up84IdNv6p8Ae7VnBDuCC/smYHCpMB7C2aN1ZXyc=";
   };
 
-  cargoHash = "sha256-kJFI9sSMzaaYHuc7ze5Lkwt3ZVskM9rB9bvTon0XguU=";
+  # The lock file pins openvino-genai to a git fork whose openvino-sys crate
+  # carries a submodule with a symlink loop, which fetchCargoVendor cannot
+  # copy. The fork only matters for the openvino-whisper feature, which is not
+  # built here, so resolve it from crates.io instead.
+  cargoPatches = [ ./openvino-genai-from-crates-io.patch ];
+
+  cargoHash = "sha256-z3mPi/FPJtxErjMn2pqO8Gon+y0CntJw1b5pskMKhIs=";
 
   buildFeatures =
     [ ]
