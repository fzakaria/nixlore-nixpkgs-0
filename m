From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] tree-sitter-grammars.tree-sitter-ssh-client-config: 2026.8.20 -> 2026.10.29, share source with sshclientconfig
Date: Fri, 20 Nov 2026 18:46:50 +0000
Message-ID: <590959.patch.e5d4d057b4a9@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/e5d4d057b4a96513ac6fd343a19721d51705e6b4
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 8539ec639ebf..b0eb02ed3411 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2903,11 +2903,10 @@ self: {
     };
   };
 
-  ssh-client-config = rec {
-    version = "2026.8.20";
-    url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-uwiDL2Rc2kW7TiRqtjmAocceLJOFT/9yDtR4c1IU7PI=";
-    meta.license = lib.licenses.cc0;
+  ssh-client-config = self.sshclientconfig // {
+    meta = self.sshclientconfig.meta // {
+      maintainers = [ ];
+    };
   };
 
   strace = {
