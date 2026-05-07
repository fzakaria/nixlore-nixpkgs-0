From: "Sebastian August Snoer" <ssnoer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.run-nvim: fix license
Date: Thu, 07 May 2026 15:11:27 +0000
Message-ID: <517720.patch.b9cf1dea501a@nixpkgs.nixlore.dev>
In-Reply-To: <517720@nixpkgs.nixlore.dev>
References: <517720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517720/commits/b9cf1dea501a22f1e09e3bff4634a75bc3c20daa
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 84d5eac84a7e..58b4f03611fa 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3892,7 +3892,7 @@ assertNoAdditions {
     };
   });
 
-  run-nvim = super.run-nvim.overrideAttrs {
+  run-nvim = super.run-nvim.overrideAttrs (old: {
     dependencies = [
       self.telescope-nvim
     ];
@@ -3902,7 +3902,11 @@ assertNoAdditions {
       # Issue: https://github.com/NixOS/nixpkgs/issues/394939
       self.plenary-nvim
     ];
-  };
+
+    meta = old.meta // {
+      license = lib.licenses.gpl3Only;
+    };
+  });
 
   rust-tools-nvim = super.rust-tools-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
