From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/network: restart network-setup in-place on changes
Date: Fri, 30 Jan 2026 11:50:56 +0000
Message-ID: <485299.patch.7fb261638109@nixpkgs.nixlore.dev>
In-Reply-To: <485299@nixpkgs.nixlore.dev>
References: <485299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485299/commits/7fb261638109c3df60523b575e4fd4d576876241
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perform an in-place restart instead of a stop+start to avoid machines
losing network connectivity due to dependent units being stopped
during switch-to-configuration.

Ported from flyingcircusio/fc-nixos@a9651a4239e8199013222e78f97bafe3f67388eb
The change is better placed here than in fc-nixos.

PL-133570
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index b3e889341219..e8d1e461c537 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -136,6 +136,12 @@ let
           conflicts = [ "shutdown.target" ];
           wantedBy = [ "multi-user.target" ] ++ optional hasDefaultGatewaySet "network-online.target";
 
+          # Stop+starting the network can break
+          # switch-to-configuration on NFS clients by reloading the
+          # systemd config when the NFS server is unreachable. Do an
+          # in-place restart after systemd has reloaded instead.
+          stopIfChanged = false;
+
           unitConfig.ConditionCapability = "CAP_NET_ADMIN";
 
           path = [ pkgs.iproute2 ];
