From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md-lsp: init at 0.1.1
Date: Sun, 20 Jul 2025 23:09:58 +0000
Message-ID: <427033.patch.9c249131f3a8@nixpkgs.nixlore.dev>
In-Reply-To: <427033@nixpkgs.nixlore.dev>
References: <427033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427033/commits/9c249131f3a8d19af5fb2f1d555a84b3c15f3f5b
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/md-lsp/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/md/md-lsp/package.nix

diff --git a/pkgs/by-name/md/md-lsp/package.nix b/pkgs/by-name/md/md-lsp/package.nix
new file mode 100644
index 000000000000..670f57f85754
--- /dev/null
+++ b/pkgs/by-name/md/md-lsp/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "md-lsp";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "matkrin";
+    repo = "md-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LUPZBDiS9jeUZ4r3BhZOK5SeOL7KuXu+Uy7CowzCdjo=";
+  };
+
+  cargoHash = "sha256-YS7ANZlxlRpl4ww/EJM57MTb+5WAW4mH6cQoziFCv18=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+  };
+
+  meta = {
+    description = "Language server implementation for markdown files made in Rust";
+    homepage = "https://github.com/matkrin/md-lsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mahyarmirrashed ];
+    mainProgram = "md-lsp";
+  };
+})
