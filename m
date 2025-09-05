From: "Daniel" <nuxssss@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update i2pd.nix
Date: Fri, 05 Sep 2025 03:40:56 +0000
Message-ID: <440311.patch.6d5e3ca7f639@nixpkgs.nixlore.dev>
In-Reply-To: <440311@nixpkgs.nixlore.dev>
References: <440311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440311/commits/6d5e3ca7f639a166ae902e0f7f2a9277b8b9540f
X-GitHub-Login: Nuxssss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index d93f8c61629e..b76a9af79ca1 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -228,7 +228,7 @@ let
         let
           outTunOpts = [
             (sec tun.name)
-            "type = client"
+            (strOpt "type" tun.type)
             (intOpt "port" tun.port)
             (strOpt "destination" tun.destination)
           ]
@@ -250,7 +250,7 @@ let
         let
           inTunOpts = [
             (sec tun.name)
-            "type = server"
+            (strOpt "type" tun.type)
             (intOpt "port" tun.port)
             (strOpt "host" tun.address)
           ]
@@ -690,6 +690,11 @@ in
                   default = null;
                   description = "Connect to particular port at destination.";
                 };
+                type = mkOption {
+                  type = types.enum [ "client" "udpclient" ];
+                  default = "client";
+                  description = "Tunnel type for inbound tunnels.";
+                }
               }
               // commonTunOpts name;
               config = {
@@ -715,6 +720,11 @@ in
                   default = 0;
                   description = "Service port. Default to the tunnel's listen port.";
                 };
+                type = mkOption {
+                  type = types.enum [ "irc" "http" "server" "udpserver" ];
+                  default = "server";
+                  description = "Tunnel type for inbound tunnels.";
+                };
                 accessList = mkOption {
                   type = listOf str;
                   default = [ ];
