From: "Pasha Fistanto" <fistanto@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/syncthing: fix folder & device deletion override if IDs contain white-spaces
Date: Thu, 05 Mar 2026 13:09:58 +0000
Message-ID: <496885.patch.977753c5f1e0@nixpkgs.nixlore.dev>
In-Reply-To: <496885@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885/commits/977753c5f1e0f37d8d8e2f1f81fceb7f03d87685
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should fix nixosTests.syncthing-many-devices
---
 nixos/modules/services/networking/syncthing.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 788175256c6c..a230d0f56ad7 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -286,11 +286,11 @@ let
               stale_${conf_type}_ids="$(curl -X GET ${s.baseAddress} | ${jq} \
                 --argjson new_ids ${lib.escapeShellArg (builtins.toJSON s.new_conf_IDs)} \
                 --raw-output \
-                '[.[].${s.GET_IdAttrName}] - $new_ids | .[]'
+                '[.[].${s.GET_IdAttrName}] - $new_ids | .[]|@uri'
               )"
               for id in ''${stale_${conf_type}_ids}; do
                 >&2 echo "Deleting stale device: $id"
-                curl -X DELETE ${s.baseAddress}/$id
+                curl -X DELETE "${s.baseAddress}/$id"
               done
             ''
           ))
