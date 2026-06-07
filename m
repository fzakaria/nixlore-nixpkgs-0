From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-mediawiki-editor: fix python3Dependencies
Date: Sun, 07 Jun 2026 14:26:23 +0000
Message-ID: <529150.patch.a7f60f83080e@nixpkgs.nixlore.dev>
In-Reply-To: <529150@nixpkgs.nixlore.dev>
References: <529150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529150/commits/a7f60f83080e43f3a10bcf9ef8aa388ac51815f4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index af346eb995c6..6dfb586dc699 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5318,7 +5318,7 @@ assertNoAdditions {
 
   vim-mediawiki-editor = super.vim-mediawiki-editor.overrideAttrs (old: {
     passthru = old.passthru // {
-      python3Dependencies = [ python3.pkgs.mwclient ];
+      python3Dependencies = ps: [ ps.mwclient ];
     };
   });
 
