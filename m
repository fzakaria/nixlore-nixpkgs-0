From: "223740" <code@223740.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uniffi-bindgen: init at 0.32.2
Date: Wed, 28 Oct 2026 07:00:15 +0000
Message-ID: <579946.patch.bd5922543fe2@nixpkgs.nixlore.dev>
In-Reply-To: <579946@nixpkgs.nixlore.dev>
References: <579946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579946/commits/bd5922543fe2af7d07083a4ad3e20c6a5ef1a9ca
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: 223740 <code@223740.xyz>
---
 pkgs/by-name/un/uniffi-bindgen/package.nix | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/un/uniffi-bindgen/package.nix

diff --git a/pkgs/by-name/un/uniffi-bindgen/package.nix b/pkgs/by-name/un/uniffi-bindgen/package.nix
new file mode 100644
index 000000000000..ebc162aa32bc
--- /dev/null
+++ b/pkgs/by-name/un/uniffi-bindgen/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uniffi-bindgen";
+  version = "0.32.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "uniffi-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zIQ2ktwOI3MYnYinGZO52aJhm1l6SELpdNPcQ84KYsc=";
+  };
+
+  cargoHash = "sha256-6LdW3ZVYqUilmbCLslhSrTt6eVZr1QLgecGVshONKpU=";
+
+  cargoBuildFlags = [
+    "-p"
+    "uniffi"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+  buildFeatures = [ "cli" ];
+
+  checkFlags = [
+    # trybuild UI test with pinned rustc diagnostics that don't match nixpkgs' rustc
+    "--skip=test::trybuild_ui_tests"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-language bindings generator for Rust";
+    homepage = "https://mozilla.github.io/uniffi-rs";
+    changelog = "https://github.com/mozilla/uniffi-rs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ _223740 ];
+    mainProgram = "uniffi-bindgen";
+  };
+})
