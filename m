From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/92] vimPlugins.mark-radar-nvim: override license to mit
Date: Tue, 19 May 2026 17:02:15 +0000
Message-ID: <522003.patch.8d887b6a5bda@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003/commits/8d887b6a5bda0ad016fad36c9398cc1c54f17346
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 537f51fd8221..12991e18ecc2 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2421,6 +2421,12 @@ assertNoAdditions {
     dependencies = [ self.plenary-nvim ];
   };
 
+  mark-radar-nvim = super.mark-radar-nvim.overrideAttrs (old: {
+    meta = old.meta // {
+      license = lib.licenses.mit;
+    };
+  });
+
   markdoc-nvim = super.markdoc-nvim.overrideAttrs {
     dependencies = with self; [
       nvim-treesitter-parsers.markdown
