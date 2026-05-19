From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/92] vimPlugins.zeavim-vim: override license to publicDomain
Date: Tue, 19 May 2026 17:03:07 +0000
Message-ID: <522003.patch.c3690cce4edc@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003/commits/c3690cce4edce4ad36194d8489787fcf7ab0efc8
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 40cd7df32cf6..a9b032eae9ff 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -6115,6 +6115,12 @@ assertNoAdditions {
     };
   });
 
+  zeavim-vim = super.zeavim-vim.overrideAttrs (old: {
+    meta = old.meta // {
+      license = lib.licenses.publicDomain;
+    };
+  });
+
   zenbones-nvim = super.zenbones-nvim.overrideAttrs {
     checkInputs = with self; [
       # Optional lush-nvim integration
