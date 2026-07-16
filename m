From: "Nikita Denissov" <n.denissov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cloudflare-warp: update module to support new GUI and D-Bus integration
Date: Thu, 16 Jul 2026 12:16:26 +0000
Message-ID: <542553.patch.4dabb067c738@nixpkgs.nixlore.dev>
In-Reply-To: <542553@nixpkgs.nixlore.dev>
References: <542553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542553/commits/4dabb067c738a08711bacadcacbd3858fb7f5fe1
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflare-warp.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
index 9cd946903adc..f45cefc7e359 100644
--- a/nixos/modules/services/networking/cloudflare-warp.nix
+++ b/nixos/modules/services/networking/cloudflare-warp.nix
@@ -39,6 +39,15 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
+    # Load D-Bus policies so the GUI client can communicate with the system daemon
+    services.dbus.packages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+    systemd.user.services.warp-taskbar = {
+      description = "Cloudflare WARP Taskbar";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+    };
+
     networking.firewall = lib.mkIf cfg.openFirewall {
       allowedUDPPorts = [ cfg.udpPort ];
     };
