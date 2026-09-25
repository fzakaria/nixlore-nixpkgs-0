From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/openvswitch: allow group access to Unix sockets
Date: Fri, 25 Sep 2026 02:37:41 +0000
Message-ID: <566699.patch.387277ff4100@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/387277ff410009f9e65e196da0efb7ddb8bbc826
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Give the openvswitch group access to the database and management sockets
so ovn-controller can connect without running as root. ovs-vswitchd
continues to run as root.

Set its umask to preserve group write permission when binding sockets,
including when existing management sockets are recreated on restart.
---
 nixos/modules/virtualisation/openvswitch.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index bc10dcb271bf..b79ab4aa91b9 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -116,6 +116,8 @@ in
 
     in
     {
+      users.groups.openvswitch = { };
+
       assertions = [
         {
           assertion = !(builtins.hasAttr markerKey cfg.externalIds);
@@ -138,6 +140,7 @@ in
         socketConfig = {
           ListenStream = "${runDir}/db.sock";
           Service = "ovsdb.service";
+          SocketGroup = "openvswitch";
           SocketMode = "0770";
         };
       };
@@ -230,6 +233,9 @@ in
         after = [ "ovsdb.socket" ];
         path = [ cfg.package ];
         serviceConfig = {
+          Group = "openvswitch";
+          # Preserve group write access when OVS binds its Unix sockets.
+          UMask = "0007";
           ExecStart = ''
             ${cfg.package}/bin/ovs-vswitchd \
             --pidfile=/run/openvswitch/ovs-vswitchd.pid \
