From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/92] vimPlugins.BufOnly-vim: override license to vim
Date: Tue, 19 May 2026 17:01:50 +0000
Message-ID: <522003.patch.ea41e18f5632@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003/commits/ea41e18f563240717eb82ebb2208f5b314d46584
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 8267f61f94fb..9ae031758e9b 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -445,6 +445,12 @@ assertNoAdditions {
     nvimSkipModules = [ "bufferline.commands" ];
   };
 
+  BufOnly-vim = super.BufOnly-vim.overrideAttrs (old: {
+    meta = old.meta // {
+      license = lib.licenses.vim;
+    };
+  });
+
   bufresize-nvim = super.bufresize-nvim.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.mit;
