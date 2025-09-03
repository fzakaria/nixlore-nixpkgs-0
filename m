From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Refactor aria2 configuration structure
Date: Wed, 03 Sep 2025 00:05:21 +0000
Message-ID: <439746.patch.532ac8b6ae5e@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/532ac8b6ae5e65b6cce4bbad5ff63c9d693ebc0e
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index ebf030873d7d..1971ee5598e6 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -179,16 +179,15 @@ in
     };
   };
 
-  config = lib.mkMerge [
-    {
+  config = {
       # Need to open ports for proper functioning
       # Note: As we do not have a dedicated programs.aria2.openPorts, people may use services.aria2.openPorts even when !cfg.enable,
       # to allow bittorrent to work with ad-hoc invocations of aria2c.
       networking.firewall = lib.mkIf cfg.openPorts {
         allowedUDPPortRanges = config.services.aria2.settings.listen-port;
         allowedTCPPorts = lib.mkIf config.services.aria2.settings.enable-rpc [ config.services.aria2.settings.rpc-listen-port ];
-    }
-    (lib.mkIf cfg.enable {
+      };
+    lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.settings.enable-rpc;
@@ -239,7 +238,7 @@ in
         UMask = cfg.serviceUMask;
       };
     };
-  }); ];
+  };
 
   meta.maintainers = [ lib.maintainers.timhae ];
 }
