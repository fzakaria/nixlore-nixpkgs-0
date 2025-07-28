From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/xserver: Remove tty option
Date: Mon, 28 Jul 2025 02:32:06 +0000
Message-ID: <428972.patch.878c68dad349@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972/commits/878c68dad3494190e4b1d56f73f829100087e4ca
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note about sddm: The MinimumVT option has been documented as unavailable since v0.20.
---
 nixos/modules/services/display-managers/gdm.nix      |  1 -
 nixos/modules/services/display-managers/lemurs.nix   |  3 +--
 nixos/modules/services/display-managers/ly.nix       |  3 +--
 nixos/modules/services/display-managers/sddm.nix     |  4 +---
 .../services/x11/display-managers/lightdm.nix        |  1 -
 nixos/modules/services/x11/xserver.nix               | 12 +++++-------
 6 files changed, 8 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index 11675e914286..5e18c42889da 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -190,7 +190,6 @@ in
     users.groups.gdm.gid = config.ids.gids.gdm;
 
     # GDM needs different xserverArgs, presumable because using wayland by default.
-    services.xserver.tty = null;
     services.xserver.display = null;
     services.xserver.verbose = null;
 
diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index d395c946983b..bae768ab95a2 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -70,8 +70,7 @@ in
       # Required for wayland with setLoginUid = false;
       seatd.enable = true;
       xserver = {
-        # To enable user switching, allow lemurs to allocate TTYs/displays dynamically.
-        tty = null;
+        # To enable user switching, allow lemurs to allocate displays dynamically.
         display = null;
       };
       displayManager = {
diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 76047c3942a7..16d5a952e8a0 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -118,8 +118,7 @@ in
       };
 
       xserver = {
-        # To enable user switching, allow ly to allocate TTYs/displays dynamically.
-        tty = null;
+        # To enable user switching, allow ly to allocate displays dynamically.
         display = null;
       };
     };
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index d8ce1e231b3c..bbadb0573553 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -93,7 +93,6 @@ let
   }
   // optionalAttrs xcfg.enable {
     X11 = {
-      MinimumVT = if xcfg.tty != null then xcfg.tty else 7;
       ServerPath = toString xserverWrapper;
       XephyrPath = "${pkgs.xorg.xorgserver.out}/bin/Xephyr";
       SessionCommand = toString dmcfg.sessionData.wrapper;
@@ -419,8 +418,7 @@ in
     services = {
       dbus.packages = [ sddm ];
       xserver = {
-        # To enable user switching, allow sddm to allocate TTYs/displays dynamically.
-        tty = null;
+        # To enable user switching, allow sddm to allocate displays dynamically.
         display = null;
       };
     };
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 8034e779f5b8..8549b32988c9 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -336,7 +336,6 @@ in
     ];
 
     users.groups.lightdm.gid = config.ids.gids.lightdm;
-    services.xserver.tty = null; # We might start multiple X servers so let the tty increment themselves..
     services.xserver.display = null; # We specify our own display (and logfile) in xserver-wrapper up there
   };
 }
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 8df96f40106d..e90d51b19ffe 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -277,6 +277,11 @@ in
         "dir"
       ];
     })
+    (lib.mkRemovedOptionModule [
+      "services"
+      "xserver"
+      "tty"
+    ] "'services.xserver.tty' was removed because it was ineffective.")
   ];
 
   ###### interface
@@ -675,12 +680,6 @@ in
         '';
       };
 
-      tty = mkOption {
-        type = types.nullOr types.int;
-        default = 7;
-        description = "Virtual console for the X server.";
-      };
-
       display = mkOption {
         type = types.nullOr types.int;
         default = 0;
@@ -886,7 +885,6 @@ in
       "${cfg.xkb.dir}"
     ]
     ++ optional (cfg.display != null) ":${toString cfg.display}"
-    ++ optional (cfg.tty != null) "vt${toString cfg.tty}"
     ++ optional (cfg.dpi != null) "-dpi ${toString cfg.dpi}"
     ++ optional (cfg.logFile != null) "-logfile ${toString cfg.logFile}"
     ++ optional (cfg.verbose != null) "-verbose ${toString cfg.verbose}"
