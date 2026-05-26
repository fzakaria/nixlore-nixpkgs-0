From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/92] vimPlugins.jdaddy-vim: override license to vim
Date: Tue, 26 May 2026 16:15:59 +0000
Message-ID: <524501.patch.6c61841defd6@nixpkgs.nixlore.dev>
In-Reply-To: <524501@nixpkgs.nixlore.dev>
References: <524501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524501/commits/6c61841defd6179ac201b14e404c3d9823f2a223
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc75d42bfd1ec37f265293f07662b812e6281d12)
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index ac4cd9c7e5f2..8198a31283c5 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1920,6 +1920,12 @@ assertNoAdditions {
     dependencies = [ self.nvim-treesitter-legacy ];
   };
 
+  jdaddy-vim = super.jdaddy-vim.overrideAttrs (old: {
+    meta = old.meta // {
+      license = lib.licenses.vim;
+    };
+  });
+
   jdd-nvim = super.jdd-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
   };
