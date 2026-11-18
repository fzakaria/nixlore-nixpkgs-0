From: "easrng" <me@easrng.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xwayland: have hydra build xwayland used when fontDir is on
Date: Wed, 18 Nov 2026 21:55:06 +0000
Message-ID: <590092.patch.d0a740a601b6@nixpkgs.nixlore.dev>
In-Reply-To: <590092@nixpkgs.nixlore.dev>
References: <590092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590092/commits/d0a740a601b6d27ac04e4d6d961ae3f2b1b2d7a1
X-GitHub-Login: easrng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xwayland.nix           | 23 ++++++++++++-------
 .../xw/xwayland-with-font-dir/package.nix     |  4 ++++
 2 files changed, 19 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/xw/xwayland-with-font-dir/package.nix

diff --git a/nixos/modules/programs/xwayland.nix b/nixos/modules/programs/xwayland.nix
index 6d00d6fe27ed..f0918e9e202a 100644
--- a/nixos/modules/programs/xwayland.nix
+++ b/nixos/modules/programs/xwayland.nix
@@ -17,9 +17,9 @@ in
 
     defaultFontPath = lib.mkOption {
       type = lib.types.str;
-      default = lib.optionalString config.fonts.fontDir.enable "/run/current-system/sw/share/X11/fonts";
+      default = "";
       defaultText = lib.literalExpression ''
-        optionalString config.fonts.fontDir.enable "/run/current-system/sw/share/X11/fonts"
+        ""
       '';
       description = ''
         Default font path. Setting this option causes Xwayland to be rebuilt.
@@ -28,13 +28,20 @@ in
 
     package = lib.mkOption {
       type = lib.types.path;
-      default = pkgs.xwayland.override (oldArgs: {
-        inherit (cfg) defaultFontPath;
-      });
+      default =
+        if cfg.defaultFontPath == "" then
+          if config.fonts.fontDir.enable then pkgs.xwayland-with-font-dir else pkgs.xwayland
+        else
+          pkgs.xwayland.override (oldArgs: {
+            inherit (cfg) defaultFontPath;
+          });
       defaultText = lib.literalExpression ''
-        pkgs.xwayland.override (oldArgs: {
-          inherit (config.programs.xwayland) defaultFontPath;
-        })
+        if config.programs.xwayland.defaultFontPath == "" then
+          if config.fonts.fontDir.enable then pkgs.xwayland-with-font-dir else pkgs.xwayland
+        else
+          pkgs.xwayland.override (oldArgs: {
+            inherit (config.programs.xwayland) defaultFontPath;
+          });
       '';
       description = "The Xwayland package to use.";
     };
diff --git a/pkgs/by-name/xw/xwayland-with-font-dir/package.nix b/pkgs/by-name/xw/xwayland-with-font-dir/package.nix
new file mode 100644
index 000000000000..1559a4ab9f47
--- /dev/null
+++ b/pkgs/by-name/xw/xwayland-with-font-dir/package.nix
@@ -0,0 +1,4 @@
+{ xwayland }:
+xwayland.override (oldArgs: {
+  defaultFontPath = "/run/current-system/sw/share/X11/fonts";
+})
