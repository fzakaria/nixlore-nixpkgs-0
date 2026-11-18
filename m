From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/swap: Allow using fallocate for swapfiles
Date: Wed, 18 Nov 2026 16:55:17 +0000
Message-ID: <589996.patch.66bdf8bd2cf1@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996/commits/66bdf8bd2cf192f516e9d50f927af169059e6764
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index c99fd3ddf162..d2e1fb283856 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -202,6 +202,21 @@ let
           internal = true;
         };
 
+        allocationMethod = mkOption {
+          default = "dd";
+          example = "fallocate";
+          type = types.enum [
+            "dd"
+            "fallocate"
+          ];
+          description = ''
+            How the swapfile should be initialized. If "fallocate" and the device is a
+            non-btrfs swapfile, it will use {manpage}`fallocate(1)` instead of {manpage}`dd(1)`
+            to create it. In certain file systems, using "fallocate" may create files with
+            holes, which {manpage}`swapon(8)` will reject.
+          '';
+        };
+
       };
 
       config = {
@@ -311,9 +326,19 @@ in
                     truncate --size 0 "$DEVICE"
                     chattr +C "$DEVICE" 2>/dev/null || true
 
-                    echo "Creating swap file using dd and mkswap."
                     mkdir -p "$(dirname "$DEVICE")"
-                    dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
+                    ${
+                      if sw.allocationMethod == "dd" then
+                        ''
+                          echo "Creating swap file using dd and mkswap."
+                          dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
+                        ''
+                      else
+                        ''
+                          echo "Creating swap file using fallocate and mkswap."
+                          fallocate -l ${toString sw.size}M "$DEVICE"
+                        ''
+                    }
                     ${lib.optionalString (!sw.randomEncryption.enable) "mkswap \"${sw.realDevice}\""}
                   fi
                 fi
