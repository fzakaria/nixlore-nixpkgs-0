From: "Mr. why" <silicalet@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-lsp: init at 0.3.0
Date: Mon, 27 Jul 2026 05:29:47 +0000
Message-ID: <546182.patch.e1727c188fcb@nixpkgs.nixlore.dev>
In-Reply-To: <546182@nixpkgs.nixlore.dev>
References: <546182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546182/commits/e1727c188fcb81dfdaa7109c7874bdf6b5468204
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/am/amber-lsp/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/am/amber-lsp/package.nix

diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
new file mode 100644
index 000000000000..341e2e5c0d29
--- /dev/null
+++ b/pkgs/by-name/am/amber-lsp/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "amber-lsp";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "amber-lang";
+    repo = "amber-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d5FJGeQol6NPVCbZ8F97s6jiV/JrbVJMcXwro2hBJfI=";
+  };
+
+  cargoHash = "sha256-YSoNYjru/CWEYNqSkjCKFDps3XmmCRo4VaZ6n/7pI5A=";
+
+  __structuredAttrs = true;
+
+  # Running the test suite in parallel exceeds the memory available in the sandbox.
+  dontUseCargoParallelTests = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server protocol implementation for Amber";
+    homepage = "https://github.com/amber-lang/amber-lsp";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ silicalet ];
+    mainProgram = "amber-lsp";
+    platforms = lib.platforms.unix;
+  };
+})
