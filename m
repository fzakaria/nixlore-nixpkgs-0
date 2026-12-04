From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuda-oxide: 0.2.1 -> 0.5.0
Date: Fri, 04 Dec 2026 10:42:11 +0000
Message-ID: <597455.patch.2240190ac8be@nixpkgs.nixlore.dev>
In-Reply-To: <597455@nixpkgs.nixlore.dev>
References: <597455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597455/commits/2240190ac8be18ec144acb469752edb37a4c392a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cu/cuda-oxide/package.nix | 51 ++++++++++++++------------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/cu/cuda-oxide/package.nix b/pkgs/by-name/cu/cuda-oxide/package.nix
index 1332a1fc4a51..98f08e9d58a3 100644
--- a/pkgs/by-name/cu/cuda-oxide/package.nix
+++ b/pkgs/by-name/cu/cuda-oxide/package.nix
@@ -1,53 +1,58 @@
 {
   lib,
+  stdenv,
   rustPlatform,
+  rustfmt,
   fetchFromGitHub,
-  autoAddDriverRunpath,
-  cudaPackages,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cuda-oxide";
-  version = "0.2.1";
+  version = "0.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cuda-rust";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-dOa/ScWgEQre0f9MgxFVLRtuNcqr2JC61XP7FsHAP2A=";
+    tag = "cuda-oxide/v${finalAttrs.version}";
+    hash = "sha256-nXialeYbLsIz0JaD9uudY2bveagIPT23+8gSX29mCmk=";
   };
 
-  cargoHash = "sha256-3JmDEO4DC9Xhgdoa0xnpUE9nJailezqoTUk6FA7BKeI=";
+  # The repository is now a monorepo; cargo-oxide lives in the cuda-oxide workspace
+  sourceRoot = "${finalAttrs.src.name}/cuda-oxide";
 
-  nativeBuildInputs = [
-    autoAddDriverRunpath
-    cudaPackages.cuda_nvcc
-    rustPlatform.bindgenHook
-  ];
-
-  env = {
-    # requires nightly features
-    RUSTC_BOOTSTRAP = true;
-
-    # Adding `cudaPackages.cuda_cudart` allows compilation to succeed, but cargo-oxide errors at runtime:
-    #   cargo-oxide: error while loading shared libraries: libcuda.so.1: cannot open shared object file: No such file or directory
-    CUDA_HOME = (lib.getLib cudaPackages.cuda_cudart).outPath;
-
-    NIX_LDFLAGS = "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs"; # fixes -lcuda not found
-  };
+  cargoHash = "sha256-ADs10Bi7ACwP+tQLpf2k2sbaLJ3H7SStqodwBmWbLsY=";
 
   cargoBuildFlags = [
     "--package=cargo-oxide"
   ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
+  nativeCheckInputs = [
+    rustfmt
+  ];
+
+  checkFlags = [
+    # The built artifacts are not found at their expected location in the sandbox
+    "--skip=commands::tests::dashed_custom_profile_builds_with_the_pins_in_force"
+    "--skip=commands::tests::release_depfile_path_matches_real_cargo_uplift_for_hyphenated_bin"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Illegal byte sequence (APFS does not allow non-UTF-8 file names)
+    "--skip=commands::tests::toolkit_resolution_preserves_non_unicode_explicit_paths"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "cuda-oxide/v(.*)"
+    ];
+  };
 
   meta = {
     description = "Experimental Rust-to-CUDA compiler that lets you write (SIMT) GPU kernels in safe(ish), idiomatic Rust";
