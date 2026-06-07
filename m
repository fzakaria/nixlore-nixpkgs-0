From: "Jacob Michels" <jacob.michels2025@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: order tailscaled after network-online.target
Date: Sun, 07 Jun 2026 06:06:50 +0000
Message-ID: <529035.patch.71b1e12368eb@nixpkgs.nixlore.dev>
In-Reply-To: <529035@nixpkgs.nixlore.dev>
References: <529035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529035/commits/71b1e12368eb43d7163a788b5e02571bb9a21904
X-GitHub-Login: jacobmichels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tailscaled previously had only an `after` edge on
NetworkManager-wait-online.service, gated to NetworkManager setups. That
edge exists to stop an nm-online hang from killing nixos-rebuild when
NetworkManager is restarted during activation (#180175), so it is kept.

However, a systemd `After=` edge is inert at boot unless the named unit
is pulled into the same transaction, which it wasn't, so tailscaled could
start before connectivity was established. With MagicDNS enabled,
tailscaled then claims DNS (pointing resolution at 100.100.100.100) while
it can't yet reach the control plane or forward upstream queries,
breaking public DNS (#527403).

Additionally order tailscaled against network-online.target with both
`wants` and `after`. The `wants` pulls the barrier into tailscaled's
transaction so the ordering takes effect, and network-online.target is
backend-agnostic (NetworkManager, networkd, dhcpcd), fixing the
previously unguarded non-NetworkManager case too.

Resolves #527403

Assisted-by: Claude Code (Claude Opus 4.8)
---
 nixos/modules/services/networking/tailscale.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0d3e5ae78429..4ddf8c2902dd 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -144,7 +144,10 @@ in
     environment.systemPackages = [ cfg.package ]; # for the CLI
     systemd.packages = [ cfg.package ];
     systemd.services.tailscaled = {
-      after = lib.mkIf (config.networking.networkmanager.enable) [ "NetworkManager-wait-online.service" ];
+      after =
+        lib.optional config.networking.networkmanager.enable "NetworkManager-wait-online.service"
+        ++ [ "network-online.target" ];
+      wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       path = [
         (dirOf config.security.wrapperDir) # for `su` to use taildrive with correct access rights
