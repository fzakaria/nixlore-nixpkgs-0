From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/powerstation: add dbus service
Date: Tue, 18 Nov 2025 22:31:07 +0000
Message-ID: <463021.patch.250f60563b5b@nixpkgs.nixlore.dev>
In-Reply-To: <463021@nixpkgs.nixlore.dev>
References: <463021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463021/commits/250f60563b5b9ff03904dd13a66043a9c11ac18b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/powerstation.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/powerstation.nix b/nixos/modules/services/hardware/powerstation.nix
index 2ea4c96c6c96..72d8322ff607 100644
--- a/nixos/modules/services/hardware/powerstation.nix
+++ b/nixos/modules/services/hardware/powerstation.nix
@@ -17,6 +17,8 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
+    services.dbus.packages = [ cfg.package ];
+
     systemd.services.powerstation = {
       description = "PowerStation Service";
       wantedBy = [ "multi-user.target" ];
