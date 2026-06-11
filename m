From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/accounts-daemon: conditionally disable using systemd-homed backend
Date: Thu, 11 Jun 2026 13:02:44 +0000
Message-ID: <530723.patch.2f16f30649d2@nixpkgs.nixlore.dev>
In-Reply-To: <530723@nixpkgs.nixlore.dev>
References: <530723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530723/commits/2f16f30649d251ca4d48908fd4c0c81ea73f4e14
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently AccountsService sends activation requests for `org.freedesktop.home1` over DBus. This unit is provided by `systemd-homed`. If `systemd-homed` is not used, journald is flooded with error messages from both AccountsService and DBus.

This adds an option to use the patched AccountsService package that can disable the use of `systemd-homed` by AccountsService. The option is true by default, that is the default behaviour is untouched and the fix is only enabled by user intentionally.
---
 .../services/desktops/accountsservice.nix     | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktops/accountsservice.nix b/nixos/modules/services/desktops/accountsservice.nix
index fd328e357ce2..152fc18e903d 100644
--- a/nixos/modules/services/desktops/accountsservice.nix
+++ b/nixos/modules/services/desktops/accountsservice.nix
@@ -5,6 +5,17 @@
   pkgs,
   ...
 }:
+let
+  cfg = config.services.accounts-daemon;
+
+  package =
+    if (cfg.useHomed || config.services.homed.enable) then
+      pkgs.accountsservice
+    else
+      pkgs.accountsservice.override {
+        useHomed = false;
+      };
+in
 {
   meta = {
     teams = [ lib.teams.freedesktop ];
@@ -24,21 +35,28 @@
         '';
       };
 
+      useHomed = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to use systemd-homed as a backend for account metedata discovery.
+        '';
+      };
     };
 
   };
 
   ###### implementation
-  config = lib.mkIf config.services.accounts-daemon.enable {
+  config = lib.mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.accountsservice ];
+    environment.systemPackages = [ package ];
 
     # Accounts daemon looks for dbus interfaces in $XDG_DATA_DIRS/accountsservice
     environment.pathsToLink = [ "/share/accountsservice" ];
 
-    services.dbus.packages = [ pkgs.accountsservice ];
+    services.dbus.packages = [ package ];
 
-    systemd.packages = [ pkgs.accountsservice ];
+    systemd.packages = [ package ];
 
     systemd.services.accounts-daemon =
       lib.recursiveUpdate
