From: "Victor Quintana" <435victorjavier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudflare-warp: add option to disable warp taskbar service
Date: Thu, 30 Apr 2026 17:39:22 +0000
Message-ID: <515115.patch.b0e32daef9e6@nixpkgs.nixlore.dev>
In-Reply-To: <515115@nixpkgs.nixlore.dev>
References: <515115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515115/commits/b0e32daef9e6c86c17c42f0365957144a3e7dd27
X-GitHub-Login: 435vic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflare-warp.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
index 9cd946903adc..809911ba29aa 100644
--- a/nixos/modules/services/networking/cloudflare-warp.nix
+++ b/nixos/modules/services/networking/cloudflare-warp.nix
@@ -34,6 +34,10 @@ in
     openFirewall = lib.mkEnableOption "opening UDP ports in the firewall" // {
       default = true;
     };
+
+    enableTaskbar = lib.mkEnableOption "the Warp taskbar user service" // {
+      default = true;
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -93,6 +97,8 @@ in
           Group = "root";
         };
     };
+
+    systemd.user.services.warp-taskbar.enable = cfg.enableTaskbar;
   };
 
   meta.maintainers = with lib.maintainers; [ treyfortmuller ];
