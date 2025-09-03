From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update aria2.nix
Date: Wed, 03 Sep 2025 00:05:22 +0000
Message-ID: <439746.patch.af1e62b67aaa@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/af1e62b67aaa0a4f9571649bef6c34091ae791b1
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 1971ee5598e6..508fedefcc4d 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -179,7 +179,8 @@ in
     };
   };
 
-  config = {
+  config = mkMerge [
+    ({
       # Need to open ports for proper functioning
       # Note: As we do not have a dedicated programs.aria2.openPorts, people may use services.aria2.openPorts even when !cfg.enable,
       # to allow bittorrent to work with ad-hoc invocations of aria2c.
@@ -187,7 +188,8 @@ in
         allowedUDPPortRanges = config.services.aria2.settings.listen-port;
         allowedTCPPorts = lib.mkIf config.services.aria2.settings.enable-rpc [ config.services.aria2.settings.rpc-listen-port ];
       };
-    lib.mkIf cfg.enable {
+    })
+    (lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.settings.enable-rpc;
@@ -238,7 +240,7 @@ in
         UMask = cfg.serviceUMask;
       };
     };
-  };
+  })];
 
   meta.maintainers = [ lib.maintainers.timhae ];
 }
