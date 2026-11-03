From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/singularity: override with overrideAttrs if configurations are passed to mkDerivation
Date: Tue, 03 Nov 2026 00:15:25 +0000
Message-ID: <582485.patch.f3459483768f@nixpkgs.nixlore.dev>
In-Reply-To: <582485@nixpkgs.nixlore.dev>
References: <582485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582485/commits/f3459483768ffb99bc2a68665844fc9231c81c31
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/singularity.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
index d1115b361593..0f1735e66605 100644
--- a/nixos/modules/programs/singularity.nix
+++ b/nixos/modules/programs/singularity.nix
@@ -93,7 +93,7 @@ in
 
   config = lib.mkIf cfg.enable {
     programs.singularity.packageOverriden = (
-      cfg.package.override (
+      (if cfg.package.drvAttrs ? enableSuid then cfg.package.overrideAttrs else cfg.package.override) (
         {
           systemBinPaths = cfg.systemBinPaths;
         }
