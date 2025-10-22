From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: warn about trustedInterfaces
Date: Wed, 22 Oct 2025 11:03:12 +0000
Message-ID: <454518.patch.84f8761aa0cb@nixpkgs.nixlore.dev>
In-Reply-To: <454518@nixpkgs.nixlore.dev>
References: <454518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454518/commits/84f8761aa0cba7939bfc2dc3d4cfa436f708f1d6
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/tailscale.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0b6e110d2caa..aa74862a35c4 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -141,6 +141,25 @@ in
   };
 
   config = mkIf cfg.enable {
+    warnings =
+      optional
+        (
+          config.networking.firewall.enable
+          && !(any (x: x == cfg.interfaceName) config.networking.firewall.trustedInterfaces)
+        )
+        ''
+          Since version 1.52.0 Tailscale creates a firewall rule that accepts
+          all incoming traffic on its interface. This effectively disables the
+          NixOS firewall on this interface.
+
+          To disable this warning explicitly add the Tailscale interface to the
+          firewall's trustedInterfaces:
+
+              networking.firewall.trustedInterfaces = [ config.services.tailscale.interfaceName ];
+
+          <https://github.com/tailscale/tailscale/commit/ba6ec42f6d5558d04b683755aca63f88b1f2d5fc>
+        '';
+
     environment.systemPackages = [ cfg.package ]; # for the CLI
     systemd.packages = [ cfg.package ];
     systemd.services.tailscaled = {
