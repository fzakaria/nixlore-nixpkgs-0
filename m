From: "Lucas Andreussi" <lucasandreussi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fs-watcher-lsp: init at 0.1.0
Date: Fri, 27 Mar 2026 00:44:37 +0000
Message-ID: <503907.patch.2eebcfc81fa9@nixpkgs.nixlore.dev>
In-Reply-To: <503907@nixpkgs.nixlore.dev>
References: <503907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503907/commits/2eebcfc81fa92cf98a8669095a73e0499556c5a4
X-GitHub-Login: landreussi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds fs-watcher-lsp rust crate to nixpkgs.
This package can be used to add buffer auto reload in helix-editor.

The rust crate itself doesn't have any tests, but I added the passthru.tests, in case of this crate could have tests in the future.
---
 pkgs/by-name/fs/fs-watcher-lsp/package.nix | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/fs/fs-watcher-lsp/package.nix

diff --git a/pkgs/by-name/fs/fs-watcher-lsp/package.nix b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
new file mode 100644
index 000000000000..cfcb8abcc00a
--- /dev/null
+++ b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchCrate,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fs-watcher-lsp";
+  version = "0.1.0";
+
+  src = fetchCrate {
+    version = finalAttrs.version;
+    crateName = "fs_watcher_lsp";
+    hash = "sha256-zahbi8RK8aDHcVOzIk5fCIh57+SjMGAVtUvtKhpMvF0=";
+  };
+
+  cargoHash = "sha256-w1i19IV/tjyl+W0NIjjbB0R9UpGrAUuK/yWbOZUKPUA=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  buildNoDefaultFeatures = false;
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Little file system watcher LSP to reload your editor";
+    changelog = "https://codeberg.org/Zentropivity/fs_watcher_lsp/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = [ ];
+    mainProgram = "fs_watcher_lsp";
+  };
+})
