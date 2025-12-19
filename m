From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.syncthing-many-devices: reduce curl's #retries
Date: Fri, 19 Dec 2025 17:59:50 +0000
Message-ID: <472467.patch.6452d419ee86@nixpkgs.nixlore.dev>
In-Reply-To: <472467@nixpkgs.nixlore.dev>
References: <472467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472467/commits/6452d419ee8622db7d346ed8ac80d396560d0eab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c857f20038d2ea8d7dd9eff5fa16feeabd3caab)
---
 nixos/tests/syncthing/many-devices.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 0c704b3d4048..8b0fffee0517 100644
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
