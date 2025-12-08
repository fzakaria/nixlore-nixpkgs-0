From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: add autologin support
Date: Mon, 08 Dec 2025 06:28:46 +0000
Message-ID: <468888.patch.9288a664d346@nixpkgs.nixlore.dev>
In-Reply-To: <468888@nixpkgs.nixlore.dev>
References: <468888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468888/commits/9288a664d346ac9f7342a6b1dd9e03cb99f079b4
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index d9505c440a43..c72d340ada6a 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -11,6 +11,7 @@ let
   xdmcfg = xcfg.displayManager;
   cfg = config.services.displayManager.ly;
   xEnv = config.systemd.services.display-manager.environment;
+  sessionData = dmcfg.sessionData;
 
   ly = cfg.package.override { x11Support = cfg.x11Support; };
 
@@ -24,6 +25,7 @@ let
     mkOption
     mkEnableOption
     mkPackageOption
+    optionalAttrs
     ;
 
   xserverWrapper = pkgs.writeShellScript "xserver-wrapper" ''
@@ -47,7 +49,14 @@ let
     setup_cmd = dmcfg.sessionData.wrapper;
   };
 
-  finalConfig = defaultConfig // cfg.settings;
+  finalConfig =
+    defaultConfig
+    // optionalAttrs dmcfg.autoLogin.enable {
+      auto_login_service = "ly-autologin";
+      auto_login_session = sessionData.autologinSession;
+      auto_login_user = dmcfg.autoLogin.user;
+    }
+    // cfg.settings;
 
   cfgFile = iniFmt.generate "config.ini" { globalSection = finalConfig; };
 
@@ -82,9 +91,9 @@ in
 
     assertions = [
       {
-        assertion = !dmcfg.autoLogin.enable;
+        assertion = dmcfg.autoLogin.enable -> sessionData.autologinSession != null;
         message = ''
-          ly doesn't support auto login.
+          ly auto-login requires that services.displayManager.defaultSession is set.
         '';
       }
     ];
