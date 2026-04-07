From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] nixos/systemd: optionalAttrs for services.dbus.enable set
Date: Tue, 07 Apr 2026 19:24:24 +0000
Message-ID: <507695.patch.fd6c2d271b95@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/fd6c2d271b95b7fb5323881ccdcaa486aa058877
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd.nix unconditionally enables services.dbus, but
services.dbus is defined in services/system/dbus.nix. Wrap with
optionalAttrs so systemd.nix works without dbus.nix loaded — e.g.
for container profiles that do not include dbus.
---
 nixos/modules/system/boot/systemd.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index d63dc8ba8a5c..eb554e6d28b5 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -694,8 +694,6 @@ in
           "sysctl.d/50-default.conf".source = "${cfg.package}/example/sysctl.d/50-default.conf";
         };
 
-      services.dbus.enable = true;
-
       users.users.systemd-network = {
         uid = config.ids.uids.systemd-network;
         group = "systemd-network";
@@ -905,6 +903,9 @@ in
         ];
       };
     }
+    (lib.optionalAttrs (options ? services.dbus) {
+      services.dbus.enable = true;
+    })
     (lib.optionalAttrs (options ? security.polkit.extraConfig) {
       # Remove with systemd 259.4
       security.polkit.extraConfig = mkIf config.security.polkit.enable ''
