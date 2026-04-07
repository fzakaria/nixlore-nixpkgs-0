From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/48] nixos/systemd: optionalAttrs for services.dbus.enable set
Date: Tue, 07 Apr 2026 21:43:56 +0000
Message-ID: <507740.patch.bc55389a556b@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/bc55389a556be54adf7a83813e097f4ea8136c4b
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
index 8630fee489a0..b793fa44e6fb 100644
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
