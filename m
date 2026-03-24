From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kmscon: revert `hwRender` option
Date: Tue, 24 Mar 2026 07:28:11 +0000
Message-ID: <502952.patch.0a83ee6f0a21@nixpkgs.nixlore.dev>
In-Reply-To: <502952@nixpkgs.nixlore.dev>
References: <502952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502952/commits/0a83ee6f0a21a80f331d9d61d3ce3bb09d55ac9e
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/kmscon.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index eee6a41f7de4..a7fdb726dd03 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -90,7 +90,7 @@ in
 
       package = mkPackageOption pkgs "kmscon" { };
 
-      hwRender = mkEnableOption "hardware acceleration + DRM backend";
+      hwRender = mkEnableOption "3D hardware acceleration to render the console";
 
       fonts = mkOption {
         description = "Fonts used by kmscon, in order of priority.";
@@ -168,7 +168,6 @@ in
             "--"
             loginScript
           ]
-
         ))
       ];
 
@@ -194,14 +193,10 @@ in
             ) config.services.xserver.xkb
           )
         );
-        render =
-          if cfg.hwRender then
-            [
-              "drm"
-              "hwaccel"
-            ]
-          else
-            [ "no-drm" ];
+        render = optionals cfg.hwRender [
+          "drm"
+          "hwaccel"
+        ];
         fonts =
           optional (cfg.fonts != null)
             "font-name=${lib.concatMapStringsSep ", " (f: f.name) cfg.fonts}";
