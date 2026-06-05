From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/stage-2: use inherit instead of broad with
Date: Fri, 05 Jun 2026 20:23:30 +0000
Message-ID: <528563.patch.1a7448d748e7@nixpkgs.nixlore.dev>
In-Reply-To: <528563@nixpkgs.nixlore.dev>
References: <528563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528563/commits/1a7448d748e7dbbc28d49831dc79c1bee647bb1a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with lib; at the top of the file brings in the full lexical scope of lib.
which has performance implications on eval time
---
 nixos/modules/system/boot/stage-2.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index 9b72391c20ac..54e4efa8aea9 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -4,11 +4,8 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
-
+  inherit (lib) types mkOption literalExpression;
   useHostResolvConf = config.networking.resolvconf.enable && config.networking.useHostResolvConf;
 
   bootStage2 = pkgs.replaceVarsWith {
