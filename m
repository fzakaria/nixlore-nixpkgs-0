From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hygg: init at 0.1.19
Date: Sun, 05 Oct 2025 17:13:49 +0000
Message-ID: <448907.patch.dad647d69908@nixpkgs.nixlore.dev>
In-Reply-To: <448907@nixpkgs.nixlore.dev>
References: <448907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448907/commits/dad647d699081d36f19f1cca840b4428ebb9bccd
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hygg/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/hy/hygg/package.nix

diff --git a/pkgs/by-name/hy/hygg/package.nix b/pkgs/by-name/hy/hygg/package.nix
new file mode 100644
index 000000000000..ff1901af28cd
--- /dev/null
+++ b/pkgs/by-name/hy/hygg/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  pkgs,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hygg";
+  version = "0.1.19";
+
+  src = fetchFromGitHub {
+    owner = "kruseio";
+    repo = "hygg";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-wxgHlRqe/g9LppWWTzft9hTA8heuFvGkKvA7nG2PsxA=";
+  };
+
+  cargoHash = "sha256-JqM7e/xfqZnN3FuXPSEaQRH4yh5hqp2HGYM0YIcnaW4=";
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+  checkFlags = [
+    # e2e test fails since it cant find the input pdf file
+    "--skip=tests::test_end_to_end"
+    "--skip=test_epub_processing"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimalistic Vim-like TUI document reader";
+    longDescription = ''
+      Hygg provides universal document support for PDF,EPUB DOCX amongst others
+      It also comes with:
+      * keyboard based navigation - Vim-inspired keybindings
+      * Powerful search - Find anything instantly, highlight important passages, add bookmarks
+      * Never lose your place - Automatic progress saving
+      * Extensible workflows - Execute commands directly from copied text
+      * Respects your privacy - Run locally without server, or selfhost the sync server
+    '';
+    homepage = "https://terminaltrove.com/hygg";
+    downloadPage = "https://github.com/kruseio/hygg";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    maintainers = [ lib.maintainers.FKouhai ];
+  };
+})
