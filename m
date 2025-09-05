From: "Daniel" <nuxssss@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i2pd: add tunnel type options
Date: Fri, 05 Sep 2025 23:25:54 +0000
Message-ID: <440542.patch.714d15406e12@nixpkgs.nixlore.dev>
In-Reply-To: <440542@nixpkgs.nixlore.dev>
References: <440542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440542/commits/714d15406e1240ce3998a5b5dc85be82a76191d0
X-GitHub-Login: Nuxssss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index a8b04c4ebfe1..dfbff488bbfa 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -224,7 +224,7 @@ let
         let
           outTunOpts = [
             (sec tun.name)
-            (intOpt "type" tun.type)
+            (strOpt "type" tun.type)
             (intOpt "port" tun.port)
             (strOpt "destination" tun.destination)
           ]
@@ -246,7 +246,7 @@ let
         let
           inTunOpts = [
             (sec tun.name)
-            (intOpt "type" tun.type)
+            (strOpt "type" tun.type)
             (intOpt "port" tun.port)
             (strOpt "host" tun.address)
           ]
@@ -705,6 +705,14 @@ in
                   default = null;
                   description = "Connect to particular port at destination.";
                 };
+                type = mkOption {
+                  type = types.enum [
+                    "client"
+                    "udpclient"
+                  ];
+                  default = "client";
+                  description = "Tunnel type for outbound tunnels.";
+                };
               }
               // commonTunOpts name;
               config = {
@@ -740,6 +748,16 @@ in
                   default = 0;
                   description = "Service port. Default to the tunnel's listen port.";
                 };
+                type = mkOption {
+                  type = types.enum [
+                    "irc"
+                    "http"
+                    "server"
+                    "udpserver"
+                  ];
+                  default = "server";
+                  description = "Tunnel type for inbound tunnels.";
+                };
                 accessList = mkOption {
                   type = listOf str;
                   default = [ ];
