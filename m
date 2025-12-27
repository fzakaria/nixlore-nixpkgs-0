From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] nixos/thunar: remove xfce scope references
Date: Sat, 27 Dec 2025 02:31:42 +0000
Message-ID: <474484.patch.13f5219125e6@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/13f5219125e6430750903071906799e36a414432
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/thunar.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/thunar.nix b/nixos/modules/programs/thunar.nix
index 57ce59f4e7a5..76da7d94c67c 100644
--- a/nixos/modules/programs/thunar.nix
+++ b/nixos/modules/programs/thunar.nix
@@ -22,7 +22,7 @@ in
         default = [ ];
         type = lib.types.listOf lib.types.package;
         description = "List of thunar plugins to install.";
-        example = lib.literalExpression "with pkgs.xfce; [ thunar-archive-plugin thunar-volman ]";
+        example = lib.literalExpression "with pkgs; [ thunar-archive-plugin thunar-volman ]";
       };
 
     };
@@ -30,7 +30,7 @@ in
 
   config = lib.mkIf cfg.enable (
     let
-      package = pkgs.xfce.thunar.override { thunarPlugins = cfg.plugins; };
+      package = pkgs.thunar.override { thunarPlugins = cfg.plugins; };
 
     in
     {
