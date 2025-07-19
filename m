From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] nixos/systemd: remove obsolete definition for DefaultLimitCORE
Date: Sat, 19 Jul 2025 15:33:58 +0000
Message-ID: <426692.patch.9c429f004d10@nixpkgs.nixlore.dev>
In-Reply-To: <426692@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692/commits/9c429f004d100ff895b9b08432bdab38b5a73fb6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The limit was introduced in 2016 in 840f3230a202e40a4107c4ce0ccb910be69c2792,
and broken iin 2019 in bafc25691596caf2f6e034cbe5933fdd90a92b6a. Since then,
it is the exact same as systemd itself sets as default.
---
 nixos/modules/system/boot/systemd.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9f7a5b57916a..0da75aa40b03 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -424,15 +424,6 @@ in
       '';
       type = lib.types.submodule {
         freeformType = types.attrsOf unitOption;
-        options = {
-          DefaultLimitCORE = mkOption {
-            type = types.nullOr types.str;
-            default = "infinity";
-            description = ''
-              Default for the maximum size of core files created by services.
-            '';
-          };
-        };
       };
       example = {
         WatchdogDevice = "/dev/watchdog";
