From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.nvim-treesitter: fix build against main
Date: Fri, 22 Aug 2025 10:52:56 +0000
Message-ID: <435851.patch.594776319abe@nixpkgs.nixlore.dev>
In-Reply-To: <435851@nixpkgs.nixlore.dev>
References: <435851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435851/commits/594776319abe68cd50250def732c534426fec3c7
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index fba459a0689d..65ff60b68342 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -66,9 +66,11 @@ in
 
 {
   postPatch = ''
-    rm -r parser
+    mv runtime/queries queries
   '';
 
+  nvimSkipModules = [ "nvim-treesitter._meta.parsers" ];
+
   passthru = (super.nvim-treesitter.passthru or { }) // {
     inherit
       builtGrammars
