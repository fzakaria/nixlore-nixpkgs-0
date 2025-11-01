From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: explicitly set IPv6AcceptRA=yes on networking.useDHCP=true
Date: Sat, 01 Nov 2025 21:54:00 +0000
Message-ID: <457644.patch.78f74552c435@nixpkgs.nixlore.dev>
In-Reply-To: <457644@nixpkgs.nixlore.dev>
References: <457644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457644/commits/78f74552c435da59d30b983b174319dbbdddc8b3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a default NixOS installation, this setting is implied and there's no
real need to do it by yourself.

However, IPv6AcceptRA is disabled e.g. with IPv6 forwarding being
enabled. It took me a while to figure out why a machine only had an IPv4
address via DHCP, but didn't accept any RA.

It turned out that I had set

    systemd.network.config.networkConfig = {
      IPv6Forwarding = true;
    }

following upstream's recommendation[1] for setting it globally when IPv6
forwarding is desired. The result of silently turning off IPv6AcceptRA
was pretty unintuitive for me.

Since it's kinda the point of these definitions to be a fallback that
just enables automatic address allocation, I think it's reasonable to
set IPv6AcceptRA explicitly as well.

[1] https://github.com/yuwata/systemd/commit/865d314e4d294c6daa29d4ff482ca067df112316#diff-d81a981ca75657b8fc8f6ad6871cb9f8d7705944919b67dad745680ebeec1b4eR851
---
 nixos/modules/tasks/network-interfaces-systemd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 9e9a76cfbf1d..e9f86ffbba50 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -65,11 +65,13 @@ let
       };
       DHCP = "yes";
       networkConfig.IPv6PrivacyExtensions = "kernel";
+      networkConfig.IPv6AcceptRA = "yes";
     };
     networks."99-wireless-client-dhcp" = {
       matchConfig.WLANInterfaceType = "station";
       DHCP = "yes";
       networkConfig.IPv6PrivacyExtensions = "kernel";
+      networkConfig.IPv6AcceptRA = "yes";
       # We also set the route metric to one more than the default
       # of 1024, so that Ethernet is preferred if both are
       # available.
