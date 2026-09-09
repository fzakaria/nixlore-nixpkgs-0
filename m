From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuda-oxide: init at 0.2.1
Date: Wed, 09 Sep 2026 15:38:55 +0000
Message-ID: <561636.patch.6c39e19c7f56@nixpkgs.nixlore.dev>
In-Reply-To: <561636@nixpkgs.nixlore.dev>
References: <561636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561636/commits/6c39e19c7f56724eb465207c78e2a2d8005c7ffb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/NVlabs/cuda-oxide

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cu/cuda-oxide/package.nix | 64 ++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/cu/cuda-oxide/package.nix

diff --git a/pkgs/by-name/cu/cuda-oxide/package.nix b/pkgs/by-name/cu/cuda-oxide/package.nix
new file mode 100644
index 000000000000..136b049a8d31
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-oxide/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  autoAddDriverRunpath,
+  cudaPackages,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cuda-oxide";
+  version = "0.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVlabs";
+    repo = "cuda-oxide";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dOa/ScWgEQre0f9MgxFVLRtuNcqr2JC61XP7FsHAP2A=";
+  };
+
+  cargoHash = "sha256-3JmDEO4DC9Xhgdoa0xnpUE9nJailezqoTUk6FA7BKeI=";
+
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+    cudaPackages.cuda_nvcc
+    rustPlatform.bindgenHook
+  ];
+
+  env = {
+    # requires nightly features
+    RUSTC_BOOTSTRAP = true;
+
+    # Adding `cudaPackages.cuda_cudart` allows compilation to succeed, but cargo-oxide errors at runtime:
+    #   cargo-oxide: error while loading shared libraries: libcuda.so.1: cannot open shared object file: No such file or directory
+    CUDA_HOME = (lib.getLib cudaPackages.cuda_cudart).outPath;
+
+    NIX_LDFLAGS = "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs"; # fixes -lcuda not found
+  };
+
+  cargoBuildFlags = [
+    "--package=cargo-oxide"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Experimental Rust-to-CUDA compiler that lets you write (SIMT) GPU kernels in safe(ish), idiomatic Rust";
+    homepage = "https://github.com/NVlabs/cuda-oxide";
+    changelog = "https://github.com/NVlabs/cuda-oxide/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      ethancedwards8
+    ];
+    teams = with lib.teams; [ cuda ];
+    mainProgram = "cargo-oxide";
+  };
+})
