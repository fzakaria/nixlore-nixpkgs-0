From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kdeconnect: nullable package
Date: Sat, 16 Aug 2025 17:15:18 +0000
Message-ID: <434272.patch.cbf8458b9079@nixpkgs.nixlore.dev>
In-Reply-To: <434272@nixpkgs.nixlore.dev>
References: <434272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434272/commits/cbf8458b90794b436e4c9ac770354405f0a03320
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows setting `programs.kdeconnect.package = null`, which is useful in
case the user just wants to open the appropriate ports without picking
any specific package to install system-wide.
---
 nixos/modules/programs/kdeconnect.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
index f51eeb9c6ced..2024c831821a 100644
--- a/nixos/modules/programs/kdeconnect.nix
+++ b/nixos/modules/programs/kdeconnect.nix
@@ -16,6 +16,7 @@
       implementation if you use Gnome
     '';
     package = lib.mkPackageOption pkgs [ "kdePackages" "kdeconnect-kde" ] {
+      nullable = true;
       example = "gnomeExtensions.gsconnect";
     };
   };
@@ -24,7 +25,7 @@
       cfg = config.programs.kdeconnect;
     in
     lib.mkIf cfg.enable {
-      environment.systemPackages = [
+      environment.systemPackages = lib.optional (cfg.package != null) [
         cfg.package
       ];
       networking.firewall = rec {
