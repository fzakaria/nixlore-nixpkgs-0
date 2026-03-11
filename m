From: "Naitrate" <git@naitrate.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] xencelabs: fix bracing issue in hardware module
Date: Wed, 11 Mar 2026 01:16:11 +0000
Message-ID: <498693.patch.449a9c39d6e5@nixpkgs.nixlore.dev>
In-Reply-To: <498693@nixpkgs.nixlore.dev>
References: <498693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498693/commits/449a9c39d6e55363ddf8d7bdbf87cd0cfd6ddadb
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/xencelabs.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/xencelabs.nix b/nixos/modules/hardware/xencelabs.nix
index 442626b266bd..78e79e524ddc 100644
--- a/nixos/modules/hardware/xencelabs.nix
+++ b/nixos/modules/hardware/xencelabs.nix
@@ -14,14 +14,15 @@ in
 
   options = {
     hardware.xencelabs = {
-    enable = lib.mkOption {
+      enable = lib.mkOption {
         default = false;
         type = lib.types.bool;
         description = ''
           Enable Xencelabs hardware udev rules, and service.
         '';
+      };
+      package = lib.mkPackageOption pkgs "xencelabs" { };
     };
-    package = lib.mkPackageOption pkgs "xencelabs" { };
   };
 
   config = lib.mkIf cfg.enable {
