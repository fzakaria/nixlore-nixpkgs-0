From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/sane: drop unused option
Date: Tue, 03 Nov 2026 15:15:49 +0000
Message-ID: <582714.patch.051c3b921aaf@nixpkgs.nixlore.dev>
In-Reply-To: <582714@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714/commits/051c3b921aafa1f2732372819c6ff1f6b1ca93a5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/sane.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index ca905a83b1fa..1cf6805041b2 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -57,12 +57,6 @@ in
 
     hardware.sane.backends-package = lib.mkPackageOption pkgs "sane-backends" { };
 
-    hardware.sane.snapshot = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = "Use a development snapshot of SANE scanner drivers.";
-    };
-
     hardware.sane.extraBackends = lib.mkOption {
       type = lib.types.listOf lib.types.path;
       default = [ ];
@@ -153,6 +147,13 @@ in
   };
 
   ###### implementation
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "hardware"
+      "sane"
+      "snapshot"
+    ] "`hardware.sane.snapshot` did nothing and was removed.")
+  ];
 
   config = lib.mkMerge [
     (lib.mkIf enabled {
