From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/consul: avoid generating an empty /etc/consul-addrs.json file
Date: Sun, 09 Aug 2026 16:11:12 +0000
Message-ID: <550841.patch.1ea64279c93c@nixpkgs.nixlore.dev>
In-Reply-To: <550841@nixpkgs.nixlore.dev>
References: <550841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550841/commits/1ea64279c93ca9529a1cc0dc34e3908b6dd70074
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

creating this file unconditionally, even when there is nothing in
cfg.interface, gets in the way of using the immutable etc overlay.
---
 nixos/modules/services/networking/consul.nix | 70 ++++++++++----------
 1 file changed, 36 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index 781430412551..73e54a9193c3 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -20,8 +20,8 @@ let
 
   configFiles = [
     "/etc/consul.json"
-    "/etc/consul-addrs.json"
   ]
+  ++ lib.optional (devices != [ ]) "/etc/consul-addrs.json"
   ++ cfg.extraConfigFiles;
 
   devices = lib.attrValues (lib.filterAttrs (_: i: i != null) cfg.interface);
@@ -233,41 +233,43 @@ in
                 else
                   "";
             in
-            ''
-              # Determine interface addresses
-              getAddrOnce () {
-                ip ${family} addr show dev "$1" scope global \
-                  | awk -F '[ /\t]*' '/inet/ {print $3}' | head -n 1
-              }
-              getAddr () {
-                ADDR="$(getAddrOnce $1)"
-                LEFT=60 # Die after 1 minute
-                while [ -z "$ADDR" ]; do
-                  sleep 1
-                  LEFT=$(expr $LEFT - 1)
-                  if [ "$LEFT" -eq "0" ]; then
-                    echo "Address lookup timed out"
-                    exit 1
-                  fi
+            lib.optionalString (devices != [ ]) (
+              ''
+                # Determine interface addresses
+                getAddrOnce () {
+                  ip ${family} addr show dev "$1" scope global \
+                    | awk -F '[ /\t]*' '/inet/ {print $3}' | head -n 1
+                }
+                getAddr () {
                   ADDR="$(getAddrOnce $1)"
-                done
-                echo "$ADDR"
-              }
-              echo "{" > /etc/consul-addrs.json
-              delim=" "
-            ''
-            + lib.concatStrings (
-              lib.flip lib.mapAttrsToList cfg.interface (
-                name: i:
-                lib.optionalString (i != null) ''
-                  echo "$delim \"${name}_addr\": \"$(getAddr "${i}")\"" >> /etc/consul-addrs.json
-                  delim=","
-                ''
+                  LEFT=60 # Die after 1 minute
+                  while [ -z "$ADDR" ]; do
+                    sleep 1
+                    LEFT=$(expr $LEFT - 1)
+                    if [ "$LEFT" -eq "0" ]; then
+                      echo "Address lookup timed out"
+                      exit 1
+                    fi
+                    ADDR="$(getAddrOnce $1)"
+                  done
+                  echo "$ADDR"
+                }
+                echo "{" > /etc/consul-addrs.json
+                delim=" "
+              ''
+              + lib.concatStrings (
+                lib.flip lib.mapAttrsToList cfg.interface (
+                  name: i:
+                  lib.optionalString (i != null) ''
+                    echo "$delim \"${name}_addr\": \"$(getAddr "${i}")\"" >> /etc/consul-addrs.json
+                    delim=","
+                  ''
+                )
               )
-            )
-            + ''
-              echo "}" >> /etc/consul-addrs.json
-            '';
+              + ''
+                echo "}" >> /etc/consul-addrs.json
+              ''
+            );
         };
       }
 
