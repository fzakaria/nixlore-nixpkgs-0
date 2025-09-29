From: "tye-exe" <tye@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-lsp: init at 0.1.18
Date: Mon, 29 Sep 2025 13:20:15 +0000
Message-ID: <447175.patch.6402dc3b86d7@nixpkgs.nixlore.dev>
In-Reply-To: <447175@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175/commits/6402dc3b86d7ea0bfe4bb2e7dc107753060eca52
X-GitHub-Login: tye-exe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lsp/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/am/amber-lsp/package.nix

diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
new file mode 100644
index 000000000000..bb267248ba07
--- /dev/null
+++ b/pkgs/by-name/am/amber-lsp/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "amber-lsp";
+  version = "0.1.18";
+
+  src = fetchFromGitHub {
+    owner = "amber-lang";
+    repo = "amber-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pY8bKWDT0tFEkDsiwxxtbqj754pkbe/HomdMAIwwzgU=";
+  };
+
+  cargoHash = "sha256-KjFvK8rWR+sRlxYPWXNAaOKMjvcmtKyednQGkwacMKA=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    # By default it wants to write to $out/amber-lsp-resources
+    wrapProgram $out/bin/amber-lsp \
+      --run '
+        export AMBER_LSP_RESOURCES_DIR="''${XDG_DATA_HOME:-$HOME/.local/share}/amber-lsp-resources"
+      '
+  '';
+
+  meta = {
+    description = "Official language server for the Amber programming language";
+    mainProgram = "amber-lsp";
+    homepage = "https://github.com/amber-lang/amber-lsp";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tye-exe ];
+  };
+})
