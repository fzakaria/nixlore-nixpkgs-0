From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: fix Tree-Sitter WASM loading
Date: Sat, 05 Sep 2026 14:33:16 +0000
Message-ID: <560218.patch.0f47f225fcd9@nixpkgs.nixlore.dev>
In-Reply-To: <560218@nixpkgs.nixlore.dev>
References: <560218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560218/commits/0f47f225fcd9f297be65436afbf94efdfeb60ab9
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index a958868097d3..67a664fce5c4 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -426,8 +426,11 @@ stdenv.mkDerivation (
         + ''
           ln -rs "$unpacked" "$packed"
         ''
+        # Some resources, such as Tree-Sitter WASM, are loaded directly from this directory.
+        # Keep it available without duplicating the extracted files.
         + ''
           rm -rf "resources/app/node_modules.asar.unpacked"
+          ln -rs "$unpacked" "resources/app/node_modules.asar.unpacked"
         ''
       )
       + (
