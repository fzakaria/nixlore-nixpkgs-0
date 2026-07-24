From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] text-embeddings-inference: init at 1.9.3
Date: Fri, 24 Jul 2026 20:25:34 +0000
Message-ID: <545378.patch.24ad3c134703@nixpkgs.nixlore.dev>
In-Reply-To: <545378@nixpkgs.nixlore.dev>
References: <545378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545378/commits/24ad3c13470363041d37d8be52167c0f4c4ad0f3
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Text Embeddings Inference (TEI) is a Rust toolkit from Hugging Face for
deploying and serving text embedding, reranking, and sequence-classification
models over HTTP and gRPC. This packages the CPU build of the
`text-embeddings-router` server.

The package carries two build-compatibility tweaks for the current
toolchain: a C standard pin (`-std=gnu17`) for the vendored oniguruma
in onig_sys 6.9.8 (GCC 15), and a vendored patch for metrics 0.23.0
(rust-lang/rust#141402).

Homepage: https://github.com/huggingface/text-embeddings-inference
Changelog: https://github.com/huggingface/text-embeddings-inference/releases
Assisted-by: Z.Ai/GLM
---
 .../metrics-141402.patch                      | 15 ++++
 .../te/text-embeddings-inference/package.nix  | 80 +++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/te/text-embeddings-inference/metrics-141402.patch
 create mode 100644 pkgs/by-name/te/text-embeddings-inference/package.nix

diff --git a/pkgs/by-name/te/text-embeddings-inference/metrics-141402.patch b/pkgs/by-name/te/text-embeddings-inference/metrics-141402.patch
new file mode 100644
index 000000000000..99ae1d4ce8a6
--- /dev/null
+++ b/pkgs/by-name/te/text-embeddings-inference/metrics-141402.patch
@@ -0,0 +1,15 @@
+--- a/src/recorder/mod.rs
++++ b/src/recorder/mod.rs
+@@ -72,7 +72,11 @@
+         // SAFETY: While we take a lifetime-less pointer to the given reference, the reference we
+         // derive _from_ the pointer is never given a lifetime that exceeds the lifetime of the
+         // input reference.
+-        let recorder_ptr = unsafe { NonNull::new_unchecked(recorder as *const _ as *mut _) };
++        // Rust >=1.9x rejects the lifetime-extending raw-pointer cast below
++        // (rust-lang/rust#141402); transmute bypasses that check. Soundness is
++        // unchanged: the guard clears the pointer before the reference is gone.
++        let recorder_ptr: NonNull<dyn Recorder> =
++            unsafe { std::mem::transmute(recorder as *const dyn Recorder) };
+ 
+         LOCAL_RECORDER.with(|local_recorder| {
+             local_recorder.set(Some(recorder_ptr));
diff --git a/pkgs/by-name/te/text-embeddings-inference/package.nix b/pkgs/by-name/te/text-embeddings-inference/package.nix
new file mode 100644
index 000000000000..9774db70c183
--- /dev/null
+++ b/pkgs/by-name/te/text-embeddings-inference/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  perl,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "text-embeddings-inference";
+  version = "1.9.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "text-embeddings-inference";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WlgGNmp5CCQjpgaiMCzOEH3xJQiroco6/Ilx57d+qZs=";
+  };
+
+  # Build only the server binary. Scoping with -p avoids compiling the
+  # python/ort/grpc-client backends (which need Python / extra native deps).
+  # Workspace default features ["candle","http","dynamic-linking"] build the
+  # pure-CPU candle backend; "dynamic-linking" is a no-op (cudarc/mkl optional).
+  cargoHash = "sha256-mQcNRmhto6825ZtpcHF0rz2GLthytXa447ZXlUIRYiE=";
+  cargoBuildFlags = [
+    "-p"
+    "text-embeddings-router"
+  ];
+
+  # perl drives AWS-LC's cmake build; cmake + pkg-config build aws-lc-sys
+  # (reqwest rustls) and openssl-sys (reqwest native-tls).
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ];
+
+  # onig_sys 6.9.8 (tokenizers) vendors oniguruma whose K&R-style `ANYARGS`
+  # macro expands to `()`. Under GCC 15's default (C23) `()` means `(void)`,
+  # so the macro's call sites fail as "too many arguments" hard errors; use the
+  # pre-C23 semantics where `()` is an unspecified (K&R) prototype.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
+  postPatch = ''
+    # metrics 0.23.0 stores a borrowed trait object in a thread-local via a raw
+    # pointer cast; Rust >=1.9x rejects the lifetime-extending cast
+    # (rust-lang/rust#141402). transmute bypasses that check without changing
+    # soundness (the guard clears the pointer before the reference is gone).
+    patch -p1 -d "$cargoDepsCopy"/*/metrics-0.23.0 < ${./metrics-141402.patch}
+  '';
+
+  doCheck = false; # tests download models from the Hugging Face Hub (network)
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Inference server for embedding, reranking, and sequence classification models";
+    homepage = "https://github.com/huggingface/text-embeddings-inference";
+    changelog = "https://github.com/huggingface/text-embeddings-inference/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.gdifolco ];
+    platforms = lib.platforms.linux;
+    mainProgram = "text-embeddings-router";
+  };
+})
