From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terminfo: gate initrd entries on shell
Date: Thu, 10 Dec 2026 02:00:41 +0000
Message-ID: <600125.patch.b88a9dd75aba@nixpkgs.nixlore.dev>
In-Reply-To: <600125@nixpkgs.nixlore.dev>
References: <600125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600125/commits/b88a9dd75aba200258b9b9fa8b0ba2c8d6f16690
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/terminfo.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index 15f6ffb423b0..2d434524c45d 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -65,15 +65,17 @@
       source = "${config.system.path}/share/terminfo";
     };
 
-    boot.initrd.systemd.contents = lib.listToAttrs (
-      lib.map
-        (ti: lib.nameValuePair "/etc/terminfo/${ti}" { source = "${pkgs.ncurses}/share/terminfo/${ti}"; })
-        [
-          "l/linux"
-          "v/vt100"
-          "v/vt102"
-          "v/vt220"
-        ]
+    boot.initrd.systemd.contents = lib.mkIf config.boot.initrd.systemd.shell.enable (
+      lib.listToAttrs (
+        lib.map
+          (ti: lib.nameValuePair "/etc/terminfo/${ti}" { source = "${pkgs.ncurses}/share/terminfo/${ti}"; })
+          [
+            "l/linux"
+            "v/vt100"
+            "v/vt102"
+            "v/vt220"
+          ]
+      )
     );
 
     environment.profileRelativeSessionVariables = {
