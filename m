From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] tree-sitter-grammars.tree-sitter-wat: share source with wast
Date: Fri, 20 Nov 2026 18:46:46 +0000
Message-ID: <590959.patch.b73c36d74d20@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/b73c36d74d204427d255673554de1d0611166d20
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix   | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index cf33be35c342..5a4043b2ba5b 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3463,21 +3463,8 @@ self: {
     };
   };
 
-  wat = {
-    version = "0-unstable-2022-05-17";
-    url = "github:wasm-lsp/tree-sitter-wasm";
-    rev = "2ca28a9f9d709847bf7a3de0942a84e912f59088";
-    hash = "sha256-a1l4RsGpRQfUxEjwewyKiV0G7J2DHZW6+y1HnjREYAs=";
+  wat = self.wast // {
     location = "wat";
-    meta = {
-      license = with lib.licenses; [
-        asl20
-        llvm-exception
-      ];
-      maintainers = with lib.maintainers; [
-        aciceri
-      ];
-    };
   };
 
   werk = {
