From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Refactor aria2 configuration for firewall settings
Date: Wed, 03 Sep 2025 00:05:18 +0000
Message-ID: <439746.patch.1186803b16f5@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/1186803b16f5fc4e4625b639821fc1c2fa479c8a
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 22 +++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 295d7dccd43f..cb873790cae5 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -179,15 +179,16 @@ in
     };
   };
 
-  # Need to open ports for proper functioning
-  # Note: As we do not have a dedicated programs.aria2.openPorts, people may use services.aria2.openPorts even when !cfg.enable,
-  # to allow bittorrent to work with ad-hoc invocations of aria2c.
-  config.networking.firewall = lib.mkIf cfg.openPorts {
-    allowedUDPPortRanges = config.services.aria2.settings.listen-port;
-    allowedTCPPorts = lib.mkIf config.services.aria2.settings.enable-rpc [ config.services.aria2.settings.rpc-listen-port ];
-  };
-
-  config = lib.mkIf cfg.enable {
+  config = lib.mkMerge [
+    {
+      # Need to open ports for proper functioning
+      # Note: As we do not have a dedicated programs.aria2.openPorts, people may use services.aria2.openPorts even when !cfg.enable,
+      # to allow bittorrent to work with ad-hoc invocations of aria2c.
+      networking.firewall = lib.mkIf cfg.openPorts {
+        allowedUDPPortRanges = config.services.aria2.settings.listen-port;
+        allowedTCPPorts = lib.mkIf config.services.aria2.settings.enable-rpc [ config.services.aria2.settings.rpc-listen-port ];
+    }
+    lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.settings.enable-rpc;
@@ -238,7 +239,8 @@ in
         UMask = cfg.serviceUMask;
       };
     };
-  };
+  }
+  ];
 
   meta.maintainers = [ lib.maintainers.timhae ];
 }
