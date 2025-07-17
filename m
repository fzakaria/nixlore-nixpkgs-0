From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs.vim: enforce enable setting
Date: Thu, 17 Jul 2025 05:26:44 +0000
Message-ID: <425997.patch.eb80016e4a77@nixpkgs.nixlore.dev>
In-Reply-To: <425997@nixpkgs.nixlore.dev>
References: <425997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425997/commits/eb80016e4a77389cd5953c756e7e45232c72428c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught by manual code review.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/modules/programs/vim.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index 80dc3cdd3959..dc9f672a327e 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -17,11 +17,7 @@ in
     package = lib.mkPackageOption pkgs "vim" { example = [ "vim-full" ]; };
   };
 
-  # TODO: convert it into assert after 24.11 release
-  config = lib.mkIf (cfg.enable || cfg.defaultEditor) {
-    warnings = lib.mkIf (cfg.defaultEditor && !cfg.enable) [
-      "programs.vim.defaultEditor will only work if programs.vim.enable is enabled, which will be enforced after the 24.11 release"
-    ];
+  config = lib.mkIf cfg.enable {
     environment = {
       systemPackages = [ cfg.package ];
       variables.EDITOR = lib.mkIf cfg.defaultEditor (lib.mkOverride 900 "vim");
