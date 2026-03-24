From: "Dan Theriault" <dan@theriault.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: do not set loose reverse path filtering
Date: Tue, 24 Mar 2026 03:31:23 +0000
Message-ID: <502918.patch.72baf48fd3dc@nixpkgs.nixlore.dev>
In-Reply-To: <502918@nixpkgs.nixlore.dev>
References: <502918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502918/commits/72baf48fd3dcb2fc87cf7d8755e79c59e2b888f5
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of Tailscale v1.96.2, Tailscale's firewall rules properly mark their
traffic, eliminating the need for this setting.
---
 nixos/modules/services/networking/tailscale.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0d3e5ae78429..ba7100fc7744 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -72,7 +72,6 @@ in
 
         To use these these features, you will still need to call `sudo tailscale up` with the relevant flags like `--advertise-exit-node` and `--exit-node`.
 
-        When set to `client` or `both`, reverse path filtering will be set to loose instead of strict.
         When set to `server` or `both`, IP forwarding will be enabled.
       '';
     };
@@ -256,10 +255,6 @@ in
 
     networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ cfg.port ];
 
-    networking.firewall.checkReversePath = mkIf (
-      cfg.useRoutingFeatures == "client" || cfg.useRoutingFeatures == "both"
-    ) "loose";
-
     networking.dhcpcd.denyInterfaces = [ cfg.interfaceName ];
 
     systemd.network.networks."50-tailscale" = mkIf isNetworkd {
