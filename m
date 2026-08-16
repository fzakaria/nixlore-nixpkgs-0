From: "3w36zj6" <52315048+3w36zj6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shiroa: init at 0.3.0
Date: Sun, 16 Aug 2026 16:47:13 +0000
Message-ID: <553373.patch.f9e3ec2c5c3a@nixpkgs.nixlore.dev>
In-Reply-To: <553373@nixpkgs.nixlore.dev>
References: <553373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553373/commits/f9e3ec2c5c3a0db35d241d15d57eb603812eea25
X-GitHub-Login: 3w36zj6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shiroa/package.nix | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/sh/shiroa/package.nix

diff --git a/pkgs/by-name/sh/shiroa/package.nix b/pkgs/by-name/sh/shiroa/package.nix
new file mode 100644
index 000000000000..19c5feeacb3e
--- /dev/null
+++ b/pkgs/by-name/sh/shiroa/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shiroa";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Myriad-Dreamin";
+    repo = "shiroa";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-V0epGbMe4NSZznVTkuke1Vd9FCwhE99YtuQFSoU9xh0=";
+  };
+
+  cargoHash = "sha256-G99uZ5u7eiKaMW9YwpMmsP7RbfEi/tTiK9RyHQHEtlQ=";
+
+  cargoBuildFlags = [
+    "--package"
+    "shiroa"
+  ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  postInstall = ''
+    install -Dm644 LICENSE "$out/share/licenses/shiroa/LICENSE"
+    install -Dm644 assets/artifacts/LICENSE "$out/share/licenses/shiroa/artifacts/LICENSE"
+    install -Dm644 assets/artifacts/NOTICE "$out/share/licenses/shiroa/artifacts/NOTICE"
+    install -Dm644 themes/mdbook/LICENSE "$out/share/licenses/shiroa/mdbook/LICENSE"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Simple tool for creating modern online books in pure Typst";
+    homepage = "https://github.com/Myriad-Dreamin/shiroa";
+    changelog = "https://github.com/Myriad-Dreamin/shiroa/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      bitstreamVera
+      bsd0
+      bsd3
+      cc0
+      cc-by-40
+      gfl
+      mit
+      mpl20
+      ofl
+      ufl
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # WASM files in assets/artifacts
+      obfuscatedCode # minified JavaScript in assets/artifacts
+    ];
+    maintainers = with lib.maintainers; [ _3w36zj6 ];
+    mainProgram = "shiroa";
+  };
+})
