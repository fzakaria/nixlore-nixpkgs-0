From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] tree-sitter-grammars.tree-sitter-org-nvim: share source with org
Date: Fri, 20 Nov 2026 18:46:45 +0000
Message-ID: <590959.patch.7761843bdb24@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/7761843bdb2460b346708aec4865282773098d93
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 19c1e12d1b6d..cf33be35c342 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2157,12 +2157,9 @@ self: {
     };
   };
 
-  org-nvim = {
-    version = "2.0.4";
-    url = "github:nvim-orgmode/tree-sitter-org";
-    hash = "sha256-76ImC8GMW+yAKG++AHryUi+MYTmtJ5ogygC+bgNMErA=";
-    meta = {
-      license = lib.licenses.mit;
+  org-nvim = self.org // {
+    meta = self.org.meta // {
+      maintainers = [ ];
     };
   };
 
