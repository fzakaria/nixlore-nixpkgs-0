From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] aria2: Allow openPorts to be used even when service disabled.
Date: Wed, 03 Sep 2025 00:05:16 +0000
Message-ID: <439746.patch.485a8660ac03@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/485a8660ac03b78b2e2db1dacc8dc1be937597b9
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow openPorts to be used even when service disabled.

As there is no dedicated "programs.aria2.openPorts" people may want to use "services.aria2.openPorts = true;" to get bittorrent to work for ad-hoc invocations I.E. together with "services.aria2.enable = false;"
---
 nixos/modules/services/networking/aria2.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 24fe3452927e..8301aaf18202 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -55,6 +55,10 @@ in
       [ "services" "aria2" "rpcListenPort" ]
       [ "services" "aria2" "settings" "rpc-listen-port" ]
     )
+    (lib.mkRenamedOptionModule
+      [ "programs" "aria2" "openPorts" ]
+      [ "services" "aria2" "openPorts" ]
+    )
   ];
 
   options = {
@@ -175,6 +179,14 @@ in
     };
   };
 
+  # Need to open ports for proper functioning
+  # Note: As we do not have a dedicated programs.aria2.openPorts, people may use services.aria2.openPorts even when !cfg.enable,
+  # to allow bittorrent to work with ad-hoc invocations of aria2c.
+  networking.firewall = lib.mkIf cfg.openPorts {
+    allowedUDPPortRanges = config.services.aria2.settings.listen-port;
+    allowedTCPPorts = lib.mkIf config.services.aria2.settings.enable-rpc [ config.services.aria2.settings.rpc-listen-port ];
+  };
+
   config = lib.mkIf cfg.enable {
     assertions = [
       {
@@ -187,12 +199,6 @@ in
       }
     ];
 
-    # Need to open ports for proper functioning
-    networking.firewall = lib.mkIf cfg.openPorts {
-      allowedUDPPortRanges = config.services.aria2.settings.listen-port;
-      allowedTCPPorts = [ config.services.aria2.settings.rpc-listen-port ];
-    };
-
     users.users.aria2 = {
       group = "aria2";
       uid = config.ids.uids.aria2;
