From: "Giannin" <contact@giannin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.elijah-potter.harper: remove unused binary from extension
Date: Tue, 03 Mar 2026 19:37:50 +0000
Message-ID: <496311.patch.9cd106e0a091@nixpkgs.nixlore.dev>
In-Reply-To: <496311@nixpkgs.nixlore.dev>
References: <496311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496311/commits/9cd106e0a09138da4cb1f29af1b99a52a70a6876
X-GitHub-Login: MasterEvarior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/elijah-potter.harper/default.nix        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
index 89d018488b56..230daa39e134 100644
--- a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
@@ -23,7 +23,9 @@ vscode-utils.buildVscodeMarketplaceExtension {
 
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."harper.path".default = "${harper}/bin/harper-ls"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."harper.path".default = "${lib.getExe harper}"' package.json | sponge package.json
+
+    rm ./bin/harper-ls
   '';
   passthru.updateScript = vscode-extension-update-script { };
 
