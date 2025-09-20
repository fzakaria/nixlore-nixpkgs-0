From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doas: add package option
Date: Sat, 20 Sep 2025 13:15:03 +0000
Message-ID: <444629.patch.78df37f04dde@nixpkgs.nixlore.dev>
In-Reply-To: <444629@nixpkgs.nixlore.dev>
References: <444629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444629/commits/78df37f04ddef8c19c99f847bae16559b1749159
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/doas.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index 659499a24258..b470783126e7 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -7,8 +7,6 @@
 let
   cfg = config.security.doas;
 
-  inherit (pkgs) doas;
-
   mkUsrString = user: toString user;
 
   mkGrpString = group: ":${toString group}";
@@ -67,6 +65,8 @@ in
       '';
     };
 
+    package = lib.mkPackageOption pkgs "doas" { };
+
     wheelNeedsPassword = lib.mkOption {
       type = with lib.types; bool;
       default = true;
@@ -256,11 +256,11 @@ in
       setuid = true;
       owner = "root";
       group = "root";
-      source = "${doas}/bin/doas";
+      source = lib.getExe cfg.package;
     };
 
     environment.systemPackages = [
-      doas
+      cfg.package
     ];
 
     security.pam.services.doas = {
