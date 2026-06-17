From: "Brian Kaney" <bkaney@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/by-name/rh/rh: init at 0.2.1
Date: Wed, 17 Jun 2026 03:37:00 +0000
Message-ID: <532525.patch.24bb25318272@nixpkgs.nixlore.dev>
In-Reply-To: <532525@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525/commits/24bb25318272e9721518255d38d865745512d7c1
X-GitHub-Login: bkaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex
---
 pkgs/by-name/rh/rh/package.nix | 59 ++++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/rh/rh/package.nix

diff --git a/pkgs/by-name/rh/rh/package.nix b/pkgs/by-name/rh/rh/package.nix
new file mode 100644
index 000000000000..5056ed0ba266
--- /dev/null
+++ b/pkgs/by-name/rh/rh/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rh";
+  version = "0.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "reason-healthcare";
+    repo = "rh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XpAAkjPNtcirEIm772jth3vu9h9Rjr/zcZ83EvxylME=";
+  };
+
+  cargoHash = "sha256-8yR1nb6aJ9DrgN3DP/bSZjWTo5luskS/QgxNG35zIgM=";
+
+  cargoBuildFlags = [
+    "-p"
+    "rh-cli"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "rh-cli"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "High-performance FHIR toolkit and CLI written in Rust";
+    longDescription = ''
+      Rust Health (rh) is a modern, high-performance toolkit for working with
+      HL7® FHIR®, purpose-built in Rust. Ships as a cross-platform CLI, Rust
+      library crates, and WebAssembly-backed npm packages.
+
+      Features include:
+      - FHIR resource validation
+      - FHIRPath expression evaluation
+      - FHIR Shorthand (FSH) compilation
+      - CQL to ELM translation
+      - FHIR package management
+      - VCL (Value Set Composition Language) support
+    '';
+    homepage = "https://github.com/reason-healthcare/rh";
+    changelog = "https://github.com/reason-healthcare/rh/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ bkaney ];
+    mainProgram = "rh";
+    platforms = lib.platforms.all;
+  };
+})
