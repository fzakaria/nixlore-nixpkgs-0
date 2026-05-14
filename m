From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam: allow configuration of bitness of loaded extest
Date: Thu, 14 May 2026 17:55:27 +0000
Message-ID: <520162.patch.cd17ad622081@nixpkgs.nixlore.dev>
In-Reply-To: <520162@nixpkgs.nixlore.dev>
References: <520162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520162/commits/cd17ad622081d9f776d0e2c5f1d2248ce612c777
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As steam gets closer to a fully 64-bit environment, allowing users to load the 64-bit extest library (or both at the same time) helps future-proof the module. Specifically when using the experimental RT3 client, the 64-bit library is required for steam input to work on a wayland desktop, and I'm fairly certain that the 32-bit library isn't needed at all.
---
 nixos/modules/programs/steam.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 6b9cb8767dc3..3fd87a251d73 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -62,7 +62,11 @@ in
               STEAM_EXTRA_COMPAT_TOOLS_PATHS = extraCompatPaths;
             })
             // (lib.optionalAttrs cfg.extest.enable {
-              LD_PRELOAD = "${pkgs.pkgsi686Linux.extest}/lib/libextest.so";
+              LD_PRELOAD = builtins.concatStringsSep ":" (
+                builtins.map (pkg: "${pkg}/lib/libextest.so")
+                  (lib.optional cfg.extest.enable32Bit pkgs.pkgsi686Linux.extest)
+                  (lib.optional cfg.extest.enable64Bit pkgs.extest)
+              );
             })
             // (prev.extraEnv or { });
           extraLibraries =
@@ -191,10 +195,18 @@ in
       };
     };
 
-    extest.enable = lib.mkEnableOption ''
-      Load the extest library into Steam, to translate X11 input events to
-      uinput events (e.g. for using Steam Input on Wayland)
-    '';
+    extest = {
+      enable = lib.mkEnableOption ''
+        loading the extest library into Steam, to translate X11 XTEST input events to uinput events (e.g. for using Steam Input on Wayland).
+
+        The 32-bit library is loaded by default, but the 64-bit library can be loaded instead or in addition.
+      '';
+      enable32Bit = (lib.mkEnableOption "the 32-bit extest library") // {
+        default = true;
+        example = false;
+      };
+      enable64Bit = lib.mkEnableOption "the 64-bit extest library";
+    };
 
     protontricks = {
       enable = lib.mkEnableOption "protontricks, a simple wrapper for running Winetricks commands for Proton-enabled games";
