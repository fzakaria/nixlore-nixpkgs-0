From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] tree-sitter-grammars.tree-sitter-gotmpl: share source with go-template
Date: Fri, 20 Nov 2026 18:46:48 +0000
Message-ID: <590959.patch.7bc3177c639a@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/7bc3177c639ae6fe22c4e2e831a04efe89a9b541
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix     | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 416b5739cebe..655dd3f26859 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1101,16 +1101,9 @@ self: {
     };
   };
 
-  gotmpl = {
-    version = "0-unstable-2026-03-21";
-    url = "github:ngalaiko/tree-sitter-go-template";
-    rev = "aa71f63de226c5592dfbfc1f29949522d7c95fac";
-    hash = "sha256-QSzUyRDGdBH9TaG3YCHnJp12WcR8kdbsZFIk8I+JW1Y=";
-    meta = {
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        aciceri
-      ];
+  gotmpl = self.go-template // {
+    meta = self.go-template.meta // {
+      maintainers = with lib.maintainers; [ aciceri ];
     };
   };
 
