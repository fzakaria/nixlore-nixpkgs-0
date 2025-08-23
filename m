From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/podman: set firewall_backend to system firewall backend
Date: Sat, 23 Aug 2025 21:47:59 +0000
Message-ID: <436296.patch.caa850c1a22d@nixpkgs.nixlore.dev>
In-Reply-To: <436296@nixpkgs.nixlore.dev>
References: <436296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436296/commits/caa850c1a22d124cc1f1eb5ca3b8c508ec6b9d5b
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/podman/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 62bf38e31b18..c51fae7cc14f 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -235,7 +235,10 @@ in
       virtualisation.containers = {
         enable = true; # Enable common /etc/containers configuration
         containersConf.settings = {
-          network.network_backend = "netavark";
+          network = {
+            network_backend = "netavark";
+            firewall_backend = if config.networking.nftables.enable then "nftables" else "iptables";
+          };
         };
       };
 
