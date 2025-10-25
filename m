From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireguard-networkd: fix `fwMark` type error
Date: Sat, 25 Oct 2025 04:44:10 +0000
Message-ID: <455449.patch.3d956275ea1d@nixpkgs.nixlore.dev>
In-Reply-To: <455449@nixpkgs.nixlore.dev>
References: <455449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455449/commits/3d956275ea1d9ade29e9be79a388175f1324ac48
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard-networkd.nix | 9 ++++++++-
 nixos/tests/wireguard/networkd.nix                       | 6 ++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index 08a5f635e331..a33361c88f3e 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -29,6 +29,13 @@ let
 
   escapeCredentialName = input: replaceStrings [ "\\" ] [ "_" ] input;
 
+  fwMarkFromHexOrNum =
+    fwMark:
+    if (lib.hasPrefix "0x" fwMark) then
+      lib.fromHexString fwMark
+    else
+      (builtins.fromTOML "v=${fwMark}").v;
+
   privateKeyCredential = interfaceName: escapeCredentialName "wireguard-${interfaceName}-private-key";
   presharedKeyCredential =
     interfaceName: peer: escapeCredentialName "wireguard-${interfaceName}-${peer.name}-preshared-key";
@@ -52,7 +59,7 @@ let
       wireguardConfig = removeNulls {
         PrivateKey = "@${privateKeyCredential name}";
         ListenPort = interface.listenPort;
-        FirewallMark = interface.fwMark;
+        FirewallMark = if interface.fwMark == null then null else (fwMarkFromHexOrNum interface.fwMark);
         RouteTable = if interface.allowedIPsAsRoutes then interface.table else null;
         RouteMetric = interface.metric;
       };
diff --git a/nixos/tests/wireguard/networkd.nix b/nixos/tests/wireguard/networkd.nix
index f353d241600a..7249cf750589 100644
--- a/nixos/tests/wireguard/networkd.nix
+++ b/nixos/tests/wireguard/networkd.nix
@@ -27,6 +27,7 @@ in
               "fc00::1/128"
             ];
             listenPort = 23542;
+            fwMark = "0x6e6978";
 
             # !!! Don't do this with real keys. The /nix store is world-readable!
             privateKeyFile = toString (pkgs.writeText "privateKey" wg-snakeoil-keys.peer0.privateKey);
@@ -60,6 +61,7 @@ in
               "fc00::2/128"
             ];
             listenPort = 23542;
+            fwMark = "30567";
 
             # !!! Don't do this with real keys. The /nix store is world-readable!
             privateKeyFile = toString (pkgs.writeText "privateKey" wg-snakeoil-keys.peer1.privateKey);
@@ -97,5 +99,9 @@ in
     with subtest("Has PSK set"):
       peer0.succeed("wg | grep 'preshared key'")
       peer1.succeed("wg | grep 'preshared key'")
+
+    with subtest("Has FwMark set"):
+      peer0.succeed("wg | grep '0x6e6978'")
+      peer1.succeed("wg | grep '0x7767'")
   '';
 }
