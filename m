From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amnezia-vpn: allow disabling systemd-resolved
Date: Thu, 20 Aug 2026 15:54:39 +0000
Message-ID: <554728.patch.88bf5d173c09@nixpkgs.nixlore.dev>
In-Reply-To: <554728@nixpkgs.nixlore.dev>
References: <554728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554728/commits/88bf5d173c09bd47e72fbd6ef2db8d55a65fa76c
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/amnezia-vpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/amnezia-vpn.nix b/nixos/modules/programs/amnezia-vpn.nix
index 22db93bde51c..ea434afb6bb9 100644
--- a/nixos/modules/programs/amnezia-vpn.nix
+++ b/nixos/modules/programs/amnezia-vpn.nix
@@ -16,7 +16,7 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
-    services.resolved.enable = true;
+    services.resolved.enable = lib.mkDefault true;
 
     systemd = {
       packages = [ cfg.package ];
