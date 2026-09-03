From: "fred21O4" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireguard: add endpointCommand option Allows using a custom command to acquire the peers endpoint This can be used for more advanced setups such as the network namespace approach described here https://www.wireguard.com/netns/
Date: Thu, 03 Sep 2026 05:55:33 +0000
Message-ID: <559383.patch.b363c190bce8@nixpkgs.nixlore.dev>
In-Reply-To: <559383@nixpkgs.nixlore.dev>
References: <559383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559383/commits/b363c190bce890320f350e370c5ac2d6ac729f4d
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/wireguard.nix | 31 ++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 771301852745..699a6b3369e5 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -326,6 +326,24 @@ let
         '';
       };
 
+      endpointCommand = mkOption {
+        default = null;
+        example = literalExpression ''
+          '''
+            echo "$(''${pkgs.dig}/bin/dig +short @1.1.1.1 example.org):51820"
+          ''''';
+        type = with types; nullOr str;
+        description = ''
+          A command that should return the peer endpoint.
+          The returned value should include the port e.g. 1.2.3.4:5432
+
+          This option can be used in advanced situations where the default
+          behaviour of resolving the peers endpoint through the systems dns
+          would not work. For example if the system has the peer configured as
+          the nameserver then dns queries would fail when the peer is down
+        '';
+      };
+
       dynamicEndpointRefreshSeconds = mkOption {
         default = null;
         defaultText = literalExpression "config.networking.wireguard.interfaces.<name>.dynamicEndpointRefreshSeconds";
@@ -505,6 +523,7 @@ let
             [ ''${wg} set ${interfaceName} peer "${peer.publicKey}"'' ]
             ++ optional (psk != null) ''preshared-key "${psk}"''
             ++ optional (peer.endpoint != null) ''endpoint "${peer.endpoint}"''
+            ++ optional (peer.endpointCommand != null) ''endpoint "$( ${peer.endpointCommand} )"''
             ++ optional (
               peer.persistentKeepalive != null
             ) ''persistent-keepalive "${toString peer.persistentKeepalive}"''
@@ -528,7 +547,8 @@ let
             # Note this will not time out on transient DNS failures such as DNS names
             # because we have set 'WG_ENDPOINT_RESOLUTION_RETRIES=infinity'.
             # Also note that 'wg' limits its maximum retry delay to 20 seconds as of writing.
-            while ${wg_setup}; do
+            while true; do
+              ${wg_setup} || true
               sleep "${toString dynamicEndpointRefreshSeconds}";
             done
           ''}
@@ -718,13 +738,16 @@ in
             message = "networking.wireguard.interfaces.${name}.generatePrivateKeyFile must not be set if networking.wireguard.interfaces.${name}.privateKey is set.";
           }) cfg.interfaces
         ))
-        ++ map (
-          { interfaceName, peer, ... }:
+        ++ concatMap ({ interfaceName, peer, ... }: [
           {
             assertion = (peer.presharedKey == null) || (peer.presharedKeyFile == null);
             message = "networking.wireguard.interfaces.${interfaceName} peer «${peer.publicKey}» has both presharedKey and presharedKeyFile set, but only one can be used.";
           }
-        ) all_peers;
+          {
+            assertion = (peer.endpoint == null) || (peer.endpointCommand == null);
+            message = "networking.wireguard.interfaces.${interfaceName} peer «${peer.publicKey}» has both endpoint and endpointCommand set, but only one can be used.";
+          }
+        ]) all_peers;
 
       boot.extraModulePackages =
         optional (usingWg && (versionOlder kernel.kernel.version "5.6")) kernel.wireguard
