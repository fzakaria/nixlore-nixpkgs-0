From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/75] nixos/klipper: lib.foldl -> builtins.all
Date: Mon, 22 Sep 2025 23:31:53 +0000
Message-ID: <445357.patch.3bfab5549b8d@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/3bfab5549b8da910981efa6a5d029b1eaae1dfae
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 9322ad5a74cc..b232a40c4c23 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -161,7 +161,7 @@ in
       {
         assertion =
           cfg.settings != null
-          -> lib.foldl (a: b: a && b) true (
+          -> builtins.all (b: b) (
             lib.mapAttrsToList (
               mcu: _: mcu != null -> (lib.hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)
             ) cfg.firmwares
