From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libinput: condition the X11 bits on X11 actually being enabled
Date: Sun, 18 Jan 2026 19:47:13 +0000
Message-ID: <481409.patch.098260877e13@nixpkgs.nixlore.dev>
In-Reply-To: <481409@nixpkgs.nixlore.dev>
References: <481409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481409/commits/098260877e139fd0a7886c498005dffea041dda8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/libinput.nix | 59 ++++++++++----------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
index 1cae86827d73..7cfce7651b54 100644
--- a/nixos/modules/services/hardware/libinput.nix
+++ b/nixos/modules/services/hardware/libinput.nix
@@ -431,39 +431,42 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      services.udev.packages = [ pkgs.libinput.out ];
+    })
 
-    services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
+    (lib.mkIf (cfg.enable && config.services.xserver.enable) {
+      services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
 
-    environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
+      # for man pages
+      environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
 
-    environment.etc =
-      let
-        cfgPath = "X11/xorg.conf.d/40-libinput.conf";
-      in
-      {
-        ${cfgPath} = {
-          source = pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
+      environment.etc =
+        let
+          cfgPath = "X11/xorg.conf.d/40-libinput.conf";
+        in
+        {
+          ${cfgPath} = {
+            source = pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
+          };
         };
-      };
-
-    services.udev.packages = [ pkgs.libinput.out ];
-
-    services.xserver.inputClassSections = [
-      (mkX11ConfigForDevice "mouse" "Pointer")
-      (mkX11ConfigForDevice "touchpad" "Touchpad")
-    ];
 
-    assertions = [
-      # already present in synaptics.nix
-      /*
-        {
-          assertion = !config.services.xserver.synaptics.enable;
-          message = "Synaptics and libinput are incompatible, you cannot enable both (in services.xserver).";
-        }
-      */
-    ];
+      services.xserver.inputClassSections = [
+        (mkX11ConfigForDevice "mouse" "Pointer")
+        (mkX11ConfigForDevice "touchpad" "Touchpad")
+      ];
 
-  };
+      assertions = [
+        # already present in synaptics.nix
+        /*
+          {
+            assertion = !config.services.xserver.synaptics.enable;
+            message = "Synaptics and libinput are incompatible, you cannot enable both (in services.xserver).";
+          }
+        */
+      ];
+    })
+  ];
 
 }
