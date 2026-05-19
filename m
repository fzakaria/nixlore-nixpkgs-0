From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/92] vimPlugins.vim-prosession: override license to vim
Date: Tue, 19 May 2026 17:02:51 +0000
Message-ID: <522003.patch.442f053c3611@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003/commits/442f053c3611a6ec59051cebaaf5dce2ee08ec7a
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 548649b099fc..3b7de11da6a7 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5560,6 +5560,12 @@ assertNoAdditions {
     };
   });
 
+  vim-prosession = super.vim-prosession.overrideAttrs (old: {
+    meta = old.meta // {
+      license = lib.licenses.vim;
+    };
+  });
+
   vim-ps1 = super.vim-ps1.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.asl20;
