From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Fix syntax for conditional RPC configuration
Date: Wed, 03 Sep 2025 00:05:19 +0000
Message-ID: <439746.patch.796244269779@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/79624426977923cd17ce28a290f0cab6b4b86c50
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index cb873790cae5..cd450067764c 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -188,7 +188,7 @@ in
         allowedUDPPortRanges = config.services.aria2.settings.listen-port;
         allowedTCPPorts = lib.mkIf config.services.aria2.settings.enable-rpc [ config.services.aria2.settings.rpc-listen-port ];
     }
-    lib.mkIf cfg.enable {
+    (lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.settings.enable-rpc;
@@ -239,8 +239,7 @@ in
         UMask = cfg.serviceUMask;
       };
     };
-  }
-  ];
+  })];
 
   meta.maintainers = [ lib.maintainers.timhae ];
 }
