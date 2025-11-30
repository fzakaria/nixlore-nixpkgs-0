From: "Elec3137" <elec3137@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/waydroid: use waydroid-nftables by default also if kernel version >= 6.17
Date: Sun, 30 Nov 2025 04:03:39 +0000
Message-ID: <466473.patch.b939e063bae5@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473/commits/b939e063bae5e447ede077cbf457600ec4c303e7
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/waydroid.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
index 39a8139c085c..70cda270e89f 100644
--- a/nixos/modules/virtualisation/waydroid.nix
+++ b/nixos/modules/virtualisation/waydroid.nix
@@ -26,8 +26,15 @@ in
   options.virtualisation.waydroid = {
     enable = lib.mkEnableOption "Waydroid";
     package = lib.mkPackageOption pkgs "waydroid" { } // {
-      default = if config.networking.nftables.enable then pkgs.waydroid-nftables else pkgs.waydroid;
-      defaultText = lib.literalExpression "if config.networking.nftables.enable then pkgs.waydroid-nftables else pkgs.waydroid";
+      default =
+        if
+          config.networking.nftables.enable
+          || lib.versionAtLeast (lib.getVersion config.boot.kernelPackages.kernel) "6.17"
+        then
+          pkgs.waydroid-nftables
+        else
+          pkgs.waydroid;
+      defaultText = lib.literalExpression ''if config.networking.nftables.enable || lib.versionAtLeast (lib.getVersion config.boot.kernelPackages.kernel) "6.17" then pkgs.waydroid-nftables else pkgs.waydroid'';
     };
   };
 
