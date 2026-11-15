From: "meillaya" <nathanagbomed@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hoard-artifact: init at 0.1.0
Date: Sun, 15 Nov 2026 23:31:20 +0000
Message-ID: <588800.patch.70f52a3e40d7@nixpkgs.nixlore.dev>
In-Reply-To: <588800@nixpkgs.nixlore.dev>
References: <588800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588800/commits/70f52a3e40d7ed19b8603975223ae953342617aa
X-GitHub-Login: meillaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness 0.2.1-rc.5 (deepseek-flash)
---
 pkgs/by-name/ho/hoard-artifact/package.nix | 68 ++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ho/hoard-artifact/package.nix

diff --git a/pkgs/by-name/ho/hoard-artifact/package.nix b/pkgs/by-name/ho/hoard-artifact/package.nix
new file mode 100644
index 000000000000..67ee2d6f4daa
--- /dev/null
+++ b/pkgs/by-name/ho/hoard-artifact/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  cacert,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  # The nixpkgs attribute is hoard-artifact because hoard is taken by
+  # Hyde46/hoard. The upstream project and the installed binary are named
+  # hoard, so pname stays the upstream name.
+  pname = "hoard";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "meillaya";
+    repo = "hoard";
+    # Upstream tags releases; v0.1.0 is the first published crate set.
+    rev = "v0.1.0";
+    hash = "sha256-cJka6IG5DIKAX4EPMeAUBt51qT9Ov3Pb7FLX3bI3cGk=";
+  };
+
+  cargoHash = "sha256-z0B467EbW+XYK6zmzVuNdX/VpPUzzVI43d+DJIqa8DM=";
+
+  # Build the whole workspace: an install hook copies every binary to $out/bin,
+  # so both `hoard` and `hoard-gguf` land there.
+  cargoBuildFlags = [
+    "--workspace"
+  ];
+  cargoTestFlags = [
+    "--workspace"
+  ];
+
+  # reqwest and hf-xet activate aws-lc-rs through rustls; nixpkgs sets
+  # AWS_LC_SYS_USE_SYSTEM=1 for Rust builds, so provide the library instead of
+  # letting aws-lc-sys build its own copy.
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ aws-lc ];
+
+  # The Hub client tests construct a reqwest client with the system root store;
+  # point it at nixpkgs' CA bundle so `cargo test` works in the sandbox.
+  preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    export SSL_CERT_DIR="${cacert}/etc/ssl/certs"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Verifiable, content-addressed artifacts for large model files";
+    longDescription = ''
+      hoard inspects GGUF model files without decoding their tensors, computes
+      SHA-256 and BLAKE3 digests, pins artifact sets in canonical manifests, and
+      downloads files from the Hugging Face Hub with digest verification. The
+      package installs the `hoard` artifact CLI and the `hoard-gguf` inspector.
+    '';
+    homepage = "https://github.com/meillaya/hoard";
+    changelog = "https://github.com/meillaya/hoard/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.meillaya ];
+    mainProgram = "hoard";
+    platforms = lib.platforms.unix;
+  };
+})
