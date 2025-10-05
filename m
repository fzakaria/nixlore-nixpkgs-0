From: "NikodemMarek" <62289991+NikodemMarek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudflared: add edge IP version option
Date: Sun, 05 Oct 2025 19:07:35 +0000
Message-ID: <448934.patch.f28474f8dfac@nixpkgs.nixlore.dev>
In-Reply-To: <448934@nixpkgs.nixlore.dev>
References: <448934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448934/commits/f28474f8dfaceb18aa1e46b323deff1967e4a5aa
X-GitHub-Login: NikodemMarek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/cloudflared.nix       | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 4ba6a631a733..bfa624986d35 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -223,6 +223,23 @@ in
                 };
               };
 
+              edgeIPVersion = lib.mkOption {
+                type = lib.types.enum [
+                  "auto"
+                  "4"
+                  "6"
+                ];
+                default = "4";
+                description = ''
+                  Specifies the IP address version (IPv4 or IPv6) used to establish a connection between `cloudflared` and the Cloudflare global network.
+
+                  The value `auto` relies on the host operating system to determine which IP version to select. The first IP version returned from the DNS resolution of the region lookup will be used as the primary set. In dual IPv6 and IPv4 network setups, `cloudflared` will separate the IP versions into two address sets that will be used to fallback in connectivity failure scenarios.
+
+                  See [Tunnel run parameters](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/configure-tunnels/cloudflared-parameters/run-parameters/#edge-ip-version).
+                '';
+                example = "auto";
+              };
+
               default = lib.mkOption {
                 type = lib.types.str;
                 description = ''
@@ -377,7 +394,10 @@ in
           DynamicUser = true;
         };
 
-        environment.TUNNEL_ORIGIN_CERT = lib.mkIf (certFile != null) ''%d/cert.pem'';
+        environment = {
+          TUNNEL_ORIGIN_CERT = lib.mkIf (certFile != null) ''%d/cert.pem'';
+          TUNNEL_EDGE_IP_VERSION = tunnel.edgeIPVersion;
+        };
       }
     ) config.services.cloudflared.tunnels;
   };
