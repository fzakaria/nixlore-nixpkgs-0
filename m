From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: Make nixpkgs.pkgs defaultText c'n'p-able
Date: Sat, 06 Dec 2025 13:32:59 +0000
Message-ID: <468421.patch.04441322288d@nixpkgs.nixlore.dev>
In-Reply-To: <468421@nixpkgs.nixlore.dev>
References: <468421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468421/commits/04441322288debf083bc07ffb8722aeceb0fc0a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the defaultText of nixpkgs.pkgs uses the cfg variable. The search.nixos.org page is not able to resolve that variable.

Replacing "cfg" within this docs text with the non-aliased "config.nixpkgs".

(cherry picked from commit 14b19cf62d022812f1bc39be849efa2984016ed3)
---
 nixos/modules/misc/nixpkgs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 12b4a6453449..449a08a97b61 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -119,7 +119,7 @@ in
     pkgs = lib.mkOption {
       defaultText = lib.literalExpression ''
         import "''${nixos}/.." {
-          inherit (cfg) config overlays localSystem crossSystem;
+          inherit (config.nixpkgs) config overlays localSystem crossSystem;
         }
       '';
       type = pkgsType;
