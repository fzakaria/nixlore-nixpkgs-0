From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixosTests.syncthing-many-devices: reduce curl's #retries
Date: Sat, 20 Dec 2025 01:17:55 +0000
Message-ID: <472564.patch.959b050edb64@nixpkgs.nixlore.dev>
In-Reply-To: <472564@nixpkgs.nixlore.dev>
References: <472564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472564/commits/959b050edb64b6243e06f50095eddc03af8ce359
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c857f20038d2ea8d7dd9eff5fa16feeabd3caab)
---
 nixos/tests/syncthing/many-devices.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index a00026faf299..620fefc1a5ec 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -138,7 +138,7 @@ let
         (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
 
         ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
-            --retry 1000 --retry-delay 1 --retry-all-errors \
+            --retry 5 --retry-delay 1 --retry-all-errors \
             "$@"
     }
     curl -d ${lib.escapeShellArg (builtins.toJSON { deviceID = IDsToDelete.device; })} \
