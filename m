From: "lucasbclarke" <lucasbaileyclarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vimPlugins.nvim-dap-rego: add nvim-dap dependency
Date: Thu, 10 Dec 2026 19:36:55 +0000
Message-ID: <600468.patch.4db6edaa9ea5@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/4db6edaa9ea5cbe50600b0d962bd9330c7016336
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2942eed66c47..78371bd711d1 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3358,6 +3358,10 @@ assertNoAdditions {
     };
   });
 
+  nvim-dap-rego = super.nvim-dap-rego.overrideAttrs {
+    dependencies = [ self.nvim-dap ];
+  };
+
   nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs {
     dependencies = with self; [
       nvim-dap
@@ -3369,10 +3373,6 @@ assertNoAdditions {
       $CC -shared -fPIC -O2 -I src src/parser.c -o parser/dap_repl.so
       runHook postBuild
     '';
-  });
-
-  nvim-dap-rego = super.nvim-dap-rego.overrideAttrs {
-    dependencies = [ self.nvim-dap ];
   };
 
   nvim-dap-rr = super.nvim-dap-rr.overrideAttrs {
