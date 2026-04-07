From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/terminfo: optionalAttrs for sudo/sudo-rs config sets
Date: Tue, 07 Apr 2026 19:24:19 +0000
Message-ID: <507695.patch.41e553a37fc4@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/41e553a37fc46d93378c03686e18ef70ff0b9695
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

terminfo.nix sets security.sudo.extraConfig and security.sudo-rs.extraConfig,
defined in security/sudo.nix and security/sudo-rs.nix.
---
 nixos/modules/config/terminfo.nix | 116 +++++++++++++++---------------
 1 file changed, 60 insertions(+), 56 deletions(-)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index 15f6ffb423b0..9c3c6e13eb86 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -3,6 +3,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -27,66 +28,68 @@
     };
   };
 
-  config = {
+  config = lib.mkMerge [
+    {
 
-    # This should not contain packages that are broken or can't build, since it
-    # will break this expression
-    #
-    # can be generated with:
-    # lib.attrNames (lib.filterAttrs
-    #  (_: drv: (builtins.tryEval (lib.isDerivation drv && drv ? terminfo)).value)
-    #  pkgs)
-    environment.systemPackages = lib.mkIf config.environment.enableAllTerminfo (
-      map (x: x.terminfo) (
-        with pkgs.pkgsBuildBuild;
-        [
-          alacritty
-          contour
-          foot
-          ghostty
-          kitty
-          mtm
-          rio
-          rxvt-unicode-unwrapped
-          rxvt-unicode-unwrapped-emoji
-          st
-          tmux
-          wezterm
-          yaft
-        ]
-      )
-    );
+      # This should not contain packages that are broken or can't build, since it
+      # will break this expression
+      #
+      # can be generated with:
+      # lib.attrNames (lib.filterAttrs
+      #  (_: drv: (builtins.tryEval (lib.isDerivation drv && drv ? terminfo)).value)
+      #  pkgs)
+      environment.systemPackages = lib.mkIf config.environment.enableAllTerminfo (
+        map (x: x.terminfo) (
+          with pkgs.pkgsBuildBuild;
+          [
+            alacritty
+            contour
+            foot
+            ghostty
+            kitty
+            mtm
+            rio
+            rxvt-unicode-unwrapped
+            rxvt-unicode-unwrapped-emoji
+            st
+            tmux
+            wezterm
+            yaft
+          ]
+        )
+      );
 
-    environment.pathsToLink = [
-      "/share/terminfo"
-    ];
+      environment.pathsToLink = [
+        "/share/terminfo"
+      ];
 
-    environment.etc.terminfo = {
-      source = "${config.system.path}/share/terminfo";
-    };
+      environment.etc.terminfo = {
+        source = "${config.system.path}/share/terminfo";
+      };
 
-    boot.initrd.systemd.contents = lib.listToAttrs (
-      lib.map
-        (ti: lib.nameValuePair "/etc/terminfo/${ti}" { source = "${pkgs.ncurses}/share/terminfo/${ti}"; })
-        [
-          "l/linux"
-          "v/vt100"
-          "v/vt102"
-          "v/vt220"
-        ]
-    );
+      boot.initrd.systemd.contents = lib.listToAttrs (
+        lib.map
+          (ti: lib.nameValuePair "/etc/terminfo/${ti}" { source = "${pkgs.ncurses}/share/terminfo/${ti}"; })
+          [
+            "l/linux"
+            "v/vt100"
+            "v/vt102"
+            "v/vt220"
+          ]
+      );
 
-    environment.profileRelativeSessionVariables = {
-      TERMINFO_DIRS = [ "/share/terminfo" ];
-    };
+      environment.profileRelativeSessionVariables = {
+        TERMINFO_DIRS = [ "/share/terminfo" ];
+      };
 
-    environment.extraInit = ''
+      environment.extraInit = ''
 
-      # reset TERM with new TERMINFO available (if any)
-      export TERM=$TERM
-    '';
+        # reset TERM with new TERMINFO available (if any)
+        export TERM=$TERM
+      '';
 
-    security =
+    }
+    (lib.optionalAttrs (options ? security.sudo.extraConfig) (
       let
         extraConfig = ''
 
@@ -96,8 +99,9 @@
         '';
       in
       lib.mkIf config.security.sudo.keepTerminfo {
-        sudo = { inherit extraConfig; };
-        sudo-rs = { inherit extraConfig; };
-      };
-  };
+        security.sudo = { inherit extraConfig; };
+        security.sudo-rs = { inherit extraConfig; };
+      }
+    ))
+  ];
 }
