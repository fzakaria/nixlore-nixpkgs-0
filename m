From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions: init at 1.1.0
Date: Thu, 09 Oct 2025 18:55:31 +0000
Message-ID: <450393.patch.02946fff2c7d@nixpkgs.nixlore.dev>
In-Reply-To: <450393@nixpkgs.nixlore.dev>
References: <450393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450393/commits/02946fff2c7d49532c8d8e82f25823986485271c
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/prince781.vala/default.nix     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix b/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
new file mode 100644
index 000000000000..f59d515ff568
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  vala-language-server,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vala";
+    publisher = "prince781";
+    version = "1.1.0";
+    hash = "sha256-LJJDKhwzbGznyiXeB8SYir3LOM7/quYhGae1m4X/s3M=";
+  };
+
+  nativeBuildInputs = [
+    vala-language-server
+  ];
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/prince781.vala/changelog";
+    description = "Syntax highlighting and language support for the Vala / Genie languages";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=prince781.vala";
+    homepage = "https://github.com/vala-lang/vala-vscode#readme";
+    license = lib.licenses.mit;
+  };
+}
