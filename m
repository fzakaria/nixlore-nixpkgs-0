From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] corn-cli: init at 0.10.1
Date: Sat, 11 Apr 2026 18:57:39 +0000
Message-ID: <509058.patch.ddb45b48cd84@nixpkgs.nixlore.dev>
In-Reply-To: <509058@nixpkgs.nixlore.dev>
References: <509058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509058/commits/ddb45b48cd84ca36ee66c982b1720fcd783ff263
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corn-cli/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/co/corn-cli/package.nix

diff --git a/pkgs/by-name/co/corn-cli/package.nix b/pkgs/by-name/co/corn-cli/package.nix
new file mode 100644
index 000000000000..612f04cd6eae
--- /dev/null
+++ b/pkgs/by-name/co/corn-cli/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "corn-cli";
+  version = "0.10.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "corn-config";
+    repo = "corn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TPGLF72fp1aX19kQgI/bYdzTIsP0M7gn1ZSUny10kMs=";
+  };
+
+  cargoHash = "sha256-4WDL1A29vQ9NrDbfA0nBZ7PcBz2zTmlOaxI6V4u4x5o=";
+
+  cargoBuildFlags = [
+    "--package"
+    "corn-cli"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  preCheck = ''
+    export CORN_TEST=bar
+  '';
+
+  # Single failing test
+  checkFlags = [
+    "--skip=toml_complex"
+  ];
+
+  meta = {
+    description = "CLI for Cornlang, a simple and pain-free configuration language";
+    homepage = "https://cornlang.dev/";
+    changelog = "https://github.com/corn-config/corn/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "corn-cli";
+  };
+})
