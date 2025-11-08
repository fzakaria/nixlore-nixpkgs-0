From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/headscale: remove dependency on Tailscale's DERP servers
Date: Sat, 08 Nov 2025 12:49:59 +0000
Message-ID: <459740.patch.b3a733220795@nixpkgs.nixlore.dev>
In-Reply-To: <459740@nixpkgs.nixlore.dev>
References: <459740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459740/commits/b3a733220795531093fcfcdecfeb328596bc2fc6
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with them results in a failure due to no network connectivity.

https://headscale.net/stable/ref/derp/#remove-tailscales-derp-servers
---
 nixos/tests/headscale.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
index 7dc93870e0b3..819626b76b6c 100644
--- a/nixos/tests/headscale.nix
+++ b/nixos/tests/headscale.nix
@@ -38,10 +38,13 @@ in
             settings = {
               server_url = "https://headscale";
               ip_prefixes = [ "100.64.0.0/10" ];
-              derp.server = {
-                enabled = true;
-                region_id = 999;
-                stun_listen_addr = "0.0.0.0:${toString stunPort}";
+              derp = {
+                server = {
+                  enabled = true;
+                  region_id = 999;
+                  stun_listen_addr = "0.0.0.0:${toString stunPort}";
+                };
+                urls = [ ];
               };
               dns = {
                 base_domain = "tailnet";
