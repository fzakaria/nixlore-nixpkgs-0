From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wivrn: remove systemd flag
Date: Sat, 14 Feb 2026 22:49:56 +0000
Message-ID: <490529.patch.a412a4fc9932@nixpkgs.nixlore.dev>
In-Reply-To: <490529@nixpkgs.nixlore.dev>
References: <490529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490529/commits/a412a4fc9932232fa0830214cb5e4fde5e69a6d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2b56160f376bea4f22c3c94f1e217a5131132f5)
---
 nixos/modules/services/video/wivrn.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 5508a51137c3..1f67c871eb0e 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -66,7 +66,6 @@ let
   serverExec = concatStringsSep " " (
     [
       serverPackageExe
-      "--systemd"
       enabledConfig
     ]
     ++ cfg.extraServerFlags
@@ -126,24 +125,29 @@ in
             Like upstream, the application option is a list including the application and it's flags. In the case of the NixOS module however, the first element of the list must be a package. The module will assert otherwise.
             The application can be set to a single package because it gets passed to lib.toList, though this will not allow for flags to be passed.
 
+            WiVRn has good default configurations and most options can be configured at runtime so it is recommended to leave this empty and try the defaults before attempting manual configuration.
+
             See <https://github.com/WiVRn/WiVRn/blob/master/docs/configuration.md>
           '';
           default = { };
           example = literalExpression ''
             {
-              scale = 0.5;
-              bitrate = 100000000;
-              encoders = [
+              # left eye, hardware; right eye, software; transparency, hardware
+              encoder = [
+                {
+                  encoder = "vulkan";
+                  codec = "h265";
+                }
                 {
-                  encoder = "nvenc";
+                  encoder = "x264";
                   codec = "h264";
-                  width = 1.0;
-                  height = 1.0;
-                  offset_x = 0.0;
-                  offset_y = 0.0;
+                }
+                {
+                  encoder = "vulkan";
+                  codec = "h265";
                 }
               ];
-              application = [ pkgs.wlx-overlay-s ];
+              application = [ pkgs.wayvr ];
             }
           '';
         };
@@ -206,6 +210,7 @@ in
                 RestrictSUIDSGID = true;
               }
           );
+          # Needs Steam in the PATH to allow launching games from the headset
           path = [ cfg.steam.package ];
           wantedBy = mkIf cfg.autoStart [ "default.target" ];
           restartTriggers = [
