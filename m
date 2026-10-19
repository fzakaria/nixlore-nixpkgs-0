From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nixos/bcache: Drop scripted stage 1
Date: Mon, 19 Oct 2026 04:21:45 +0000
Message-ID: <575840.patch.848745c50480@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/848745c504806c6c449ea0d886d686096ef63477
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/bcache.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/tasks/bcache.nix b/nixos/modules/tasks/bcache.nix
index 1405899c787b..10d44f5b3d37 100644
--- a/nixos/modules/tasks/bcache.nix
+++ b/nixos/modules/tasks/bcache.nix
@@ -13,13 +13,8 @@ in
     example = false;
   };
   options.boot.initrd.services.bcache.enable = lib.mkEnableOption "bcache support in the initrd" // {
-    description = ''
-      *This will only be used when systemd is used in stage 1.*
-
-      Whether to enable bcache support in the initrd.
-    '';
-    default = config.boot.initrd.systemd.enable && config.boot.bcache.enable;
-    defaultText = lib.literalExpression "config.boot.initrd.systemd.enable && config.boot.bcache.enable";
+    default = config.boot.bcache.enable;
+    defaultText = lib.literalExpression "config.boot.bcache.enable";
   };
 
   config = lib.mkIf cfg.enable {
@@ -28,10 +23,6 @@ in
 
     services.udev.packages = [ pkgs.bcache-tools ];
 
-    boot.initrd.extraUdevRulesCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-      cp -v ${pkgs.bcache-tools}/lib/udev/rules.d/*.rules $out/
-    '';
-
     boot.initrd.services.udev = lib.mkIf config.boot.initrd.services.bcache.enable {
       packages = [ pkgs.bcache-tools ];
       binPackages = [ pkgs.bcache-tools ];
