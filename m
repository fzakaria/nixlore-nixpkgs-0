From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/kdeconnect: nullable package"
Date: Sat, 18 Oct 2025 08:59:54 +0000
Message-ID: <453168.patch.6c9b6c9881df@nixpkgs.nixlore.dev>
In-Reply-To: <453168@nixpkgs.nixlore.dev>
References: <453168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453168/commits/6c9b6c9881df60f15acacaa2114d504ed6ee6d8c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/kdeconnect.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
index 2024c831821a..f51eeb9c6ced 100644
--- a/nixos/modules/programs/kdeconnect.nix
+++ b/nixos/modules/programs/kdeconnect.nix
@@ -16,7 +16,6 @@
       implementation if you use Gnome
     '';
     package = lib.mkPackageOption pkgs [ "kdePackages" "kdeconnect-kde" ] {
-      nullable = true;
       example = "gnomeExtensions.gsconnect";
     };
   };
@@ -25,7 +24,7 @@
       cfg = config.programs.kdeconnect;
     in
     lib.mkIf cfg.enable {
-      environment.systemPackages = lib.optional (cfg.package != null) [
+      environment.systemPackages = [
         cfg.package
       ];
       networking.firewall = rec {
