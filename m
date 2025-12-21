From: "Nikita Mitasov" <me@ch4og.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.yy0931.vscode-sqlite3-editor: run chmod on binaries to fix extension
Date: Sun, 21 Dec 2025 03:08:49 +0000
Message-ID: <472862.patch.436f6b98adda@nixpkgs.nixlore.dev>
In-Reply-To: <472862@nixpkgs.nixlore.dev>
References: <472862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472862/commits/436f6b98addab154d0811be99ea512a8522af78a
X-GitHub-Login: ch4og
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/yy0931.vscode-sqlite3-editor/default.nix      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/yy0931.vscode-sqlite3-editor/default.nix b/pkgs/applications/editors/vscode/extensions/yy0931.vscode-sqlite3-editor/default.nix
index 984df3844b19..a923d80d7cd6 100644
--- a/pkgs/applications/editors/vscode/extensions/yy0931.vscode-sqlite3-editor/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/yy0931.vscode-sqlite3-editor/default.nix
@@ -9,6 +9,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "1.0.211";
     hash = "sha256-tU+JVFFGbL6uRMAHsc6/B+C7ZHYlEi5Bg8DMzIuL0DY=";
   };
+  postInstall = ''
+    for file in "$out/$installPrefix/bin/"*; do
+        chmod 755 "$file"
+    done
+  '';
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/yy0931.vscode-sqlite3-editor/changelog";
     description = "SQLite3 Editor for VSCode";
