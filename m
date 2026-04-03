From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/intune: add package options for intune-portal and microsoft-identity-broker
Date: Fri, 03 Apr 2026 05:20:07 +0000
Message-ID: <506208.patch.f9a6efdb51ba@nixpkgs.nixlore.dev>
In-Reply-To: <506208@nixpkgs.nixlore.dev>
References: <506208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506208/commits/f9a6efdb51ba723b46a2021eae3ccecc7a387be8
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/intune.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/security/intune.nix b/nixos/modules/services/security/intune.nix
index 59ae735a1a8c..df38630dbcc7 100644
--- a/nixos/modules/services/security/intune.nix
+++ b/nixos/modules/services/security/intune.nix
@@ -10,6 +10,8 @@ in
 {
   options.services.intune = {
     enable = lib.mkEnableOption "Microsoft Intune";
+    intune-portal.package = lib.mkPackageOption pkgs "intune-portal" { };
+    microsoft-identity-broker.package = lib.mkPackageOption pkgs "microsoft-identity-broker" { };
   };
 
   config = lib.mkIf cfg.enable {
@@ -20,16 +22,16 @@ in
 
     users.groups.microsoft-identity-broker = { };
     environment.systemPackages = [
-      pkgs.microsoft-identity-broker
-      pkgs.intune-portal
+      cfg.intune-portal.package
+      cfg.microsoft-identity-broker.package
     ];
     systemd.packages = [
-      pkgs.microsoft-identity-broker
-      pkgs.intune-portal
+      cfg.microsoft-identity-broker.package
+      cfg.intune-portal.package
     ];
 
-    systemd.tmpfiles.packages = [ pkgs.intune-portal ];
-    services.dbus.packages = [ pkgs.microsoft-identity-broker ];
+    systemd.tmpfiles.packages = [ cfg.intune-portal.package ];
+    services.dbus.packages = [ cfg.microsoft-identity-broker.package ];
   };
 
   meta = {
