From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-sbom: init at 0.10.0
Date: Wed, 06 Aug 2025 12:14:58 +0000
Message-ID: <431441.patch.b5c03f5e5906@nixpkgs.nixlore.dev>
In-Reply-To: <431441@nixpkgs.nixlore.dev>
References: <431441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431441/commits/b5c03f5e5906e6b25ba5acf96b671d05fc7a26f1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ca/cargo-sbom/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-sbom/package.nix

diff --git a/pkgs/by-name/ca/cargo-sbom/package.nix b/pkgs/by-name/ca/cargo-sbom/package.nix
new file mode 100644
index 000000000000..de854436a5fb
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-sbom/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "cargo-sbom";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "psastras";
+    repo = "sbom-rs";
+    tag = "cargo-sbom-v${finalAttrs.version}";
+    hash = "sha256-U11tUXhUD0RjnTuTSmQwBD7OSsYXBfeofDfURDwbGrc=";
+  };
+
+  cargoHash = "sha256-a0tGBTCLvYUObFeZwSxEqRPpMkEZdsO4kHnExUMrNWk=";
+
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkFlags = [
+    "--skip=test_cargo_binary_cyclonedx_1_5_example"
+    "--skip=test_cargo_binary_cyclonedx_1_6_example"
+    "--skip=test_cargo_binary_cyclonedx_example"
+    "--skip=test_cargo_binary_spdx_example"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Create software bill of materials (SBOM) for Rust";
+    homepage = "https://github.com/psastras/sbom-rs";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "cargo-sbom";
+  };
+})
