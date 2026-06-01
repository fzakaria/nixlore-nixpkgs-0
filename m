From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kernel_config: remove redundant mergeEqualOption
Date: Mon, 01 Jun 2026 08:52:24 +0000
Message-ID: <526665.patch.312b6ceed4ba@nixpkgs.nixlore.dev>
In-Reply-To: <526665@nixpkgs.nixlore.dev>
References: <526665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526665/commits/312b6ceed4bad56c3520034a89a85cfaa32a5792
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6996a952c99caa705282ba98bc3a4fcc292d8579)
---
 nixos/modules/system/boot/kernel_config.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
index 2cf34e899cae..115b55d98143 100644
--- a/nixos/modules/system/boot/kernel_config.nix
+++ b/nixos/modules/system/boot/kernel_config.nix
@@ -29,9 +29,7 @@ let
       };
 
       freeform = mkOption {
-        type = types.nullOr types.str // {
-          merge = mergeEqualOption;
-        };
+        type = types.nullOr types.str;
         default = null;
         example = ''MMC_BLOCK_MINORS.freeform = "32";'';
         description = ''
