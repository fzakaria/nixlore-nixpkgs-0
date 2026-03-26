From: "michiha" <xblackicex@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dependi-lsp: init at 1.6.1
Date: Thu, 26 Mar 2026 10:14:15 +0000
Message-ID: <503698.patch.db8213dc1b7f@nixpkgs.nixlore.dev>
In-Reply-To: <503698@nixpkgs.nixlore.dev>
References: <503698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503698/commits/db8213dc1b7f0a428eea32a5d62fc8784680dd68
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add dependi-lsp, the Language Server Protocol (LSP) backend
for the Dependi extension in Zed Editor.

It provides dependency update suggestions and vulnerability diagnostics.

- Source: mpiton/zed-dependi (v1.6.1)
- Build system: rustPlatform.buildRustPackage
- Subdir: dependi-lsp
- Tests disabled (require network)
---
 pkgs/by-name/de/dependi-lsp/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/de/dependi-lsp/package.nix

diff --git a/pkgs/by-name/de/dependi-lsp/package.nix b/pkgs/by-name/de/dependi-lsp/package.nix
new file mode 100644
index 000000000000..82347a594dea
--- /dev/null
+++ b/pkgs/by-name/de/dependi-lsp/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dependi-lsp";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "mpiton";
+    repo = "zed-dependi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pqkCgyfyEi83fuJGblOyQHTKsed+44Pa2EzlqaHOHi8=";
+  };
+
+  cargoRoot = "dependi-lsp";
+  buildAndTestSubdir = "dependi-lsp";
+  cargoHash = "sha256-G1CdEZwDb75UHOflUJvyynyF31Nhl5kVHsxNZCarAPA=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "dependi-lsp"
+  ];
+
+  # Integration tests require network access.
+  doCheck = false;
+
+  meta = {
+    description = "LSP backend for the Dependi extension in Zed Editor";
+    homepage = "https://mpiton.github.io/zed-dependi";
+    changelog = "https://github.com/mpiton/zed-dependi/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "dependi-lsp";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ xBLACKICEx ];
+  };
+})
