From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/npm: update npm package reference
Date: Tue, 03 Mar 2026 00:00:30 +0000
Message-ID: <496021.patch.bcf5e671df4e@nixpkgs.nixlore.dev>
In-Reply-To: <496021@nixpkgs.nixlore.dev>
References: <496021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496021/commits/bcf5e671df4efb886d8f787ef8cb54e5867c749a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no nodePackages.npm anymore, instead it's nodejs in disguise.
---
 nixos/modules/programs/npm.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/programs/npm.nix b/nixos/modules/programs/npm.nix
index 2f3a4064ef05..447aebb61788 100644
--- a/nixos/modules/programs/npm.nix
+++ b/nixos/modules/programs/npm.nix
@@ -16,9 +16,7 @@ in
     programs.npm = {
       enable = lib.mkEnableOption "{command}`npm` global config";
 
-      package = lib.mkPackageOption pkgs [ "nodePackages" "npm" ] {
-        example = "nodePackages_13_x.npm";
-      };
+      package = lib.mkPackageOption pkgs "nodejs" { };
 
       npmrc = lib.mkOption {
         type = lib.types.lines;
