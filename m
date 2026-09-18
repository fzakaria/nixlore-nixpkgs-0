From: "Sebastian Rieger" <sebastian.rieger@informatik.hs-fulda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pumpkin: install whitelist.json where pumpkin reads it
Date: Fri, 18 Sep 2026 18:05:00 +0000
Message-ID: <564671.patch.c465a5713d72@nixpkgs.nixlore.dev>
In-Reply-To: <564671@nixpkgs.nixlore.dev>
References: <564671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564671/commits/c465a5713d72b4a66c5a98571e1442624c6ed5a3
X-GitHub-Login: srieger1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pumpkin 0.1.0 reads banned/ops/whitelist JSON from <dataDir>/data/
(its DATA_FOLDER constant in pumpkin/src/data/mod.rs), but the module
installed whitelist.json into the state directory root. The server
therefore started with an empty whitelist and rejected whitelisted
accounts with multiplayer.disconnect.not_whitelisted, even though the
file was present and correct. Rejections are not logged server-side,
which makes this hard to diagnose.

Verified on NixOS unstable against pkgs.pumpkin
0.1.0-unstable-2026-07-25: with the fix the whitelist loads and
whitelisted accounts join; without it the rejection is reproducible.

Signed-off-by: Sebastian Rieger <sebastian.rieger@informatik.hs-fulda.de>
---
 nixos/modules/services/games/pumpkin.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
index 115ef8a3ca8e..1c79adfb1c2c 100644
--- a/nixos/modules/services/games/pumpkin.nix
+++ b/nixos/modules/services/games/pumpkin.nix
@@ -869,8 +869,10 @@ in
           "$CREDENTIALS_DIRECTORY/velocity-secret" "${cfg.dataDir}/pumpkin.toml"
       ''
       + lib.optionalString (cfg.whitelist.entries != [ ]) ''
-        if [ ! -e "${cfg.dataDir}/whitelist.json" ]; then
-          install -m600 ${whitelistFile} "${cfg.dataDir}/whitelist.json"
+        # Pumpkin reads whitelist.json from its data/ subdirectory (DATA_FOLDER).
+        mkdir -p "${cfg.dataDir}/data"
+        if [ ! -e "${cfg.dataDir}/data/whitelist.json" ]; then
+          install -m600 ${whitelistFile} "${cfg.dataDir}/data/whitelist.json"
         fi
       '';
 
