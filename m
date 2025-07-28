From: "Foxocube" <git@foxocube.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nh: Add options for specific flakes
Date: Mon, 28 Jul 2025 20:50:49 +0000
Message-ID: <429190.patch.539f513c7009@nixpkgs.nixlore.dev>
In-Reply-To: <429190@nixpkgs.nixlore.dev>
References: <429190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429190/commits/539f513c7009979fd2e1d613d523f47e72cd357c
X-GitHub-Login: girlpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nh.nix | 76 ++++++++++++++++++++++++++++++++---
 1 file changed, 70 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index fd9229bd71d1..5455c0f8cbb0 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -28,15 +28,48 @@ in
         `nh os switch`. This behaviour can be overriden per-command with environment
         variables that will take priority.
 
-        - `NH_OS_FLAKE`: will take priority for `nh os` commands.
-        - `NH_HOME_FLAKE`: will take priority for `nh home` commands.
-        - `NH_DARWIN_FLAKE`: will take priority for `nh darwin` commands.
+        - `osFlake`: will take priority for `nh os` commands.
+        - `homeFlake`: will take priority for `nh home` commands.
+        - `darwinFlake`: will take priority for `nh darwin` commands.
 
         The formerly valid `FLAKE` is now deprecated by nh, and will cause hard errors
         in future releases if `NH_FLAKE` is not set.
       '';
     };
 
+    osFlake = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        The string that will be used for the `NH_OS_FLAKE` environment variable.
+
+        `NH_OS_FLAKE` is used by nh as the default flake for performing `nh os` actions,
+        such as `nh os switch`. Setting this will take priority over the `flake` option.
+      '';
+    };
+
+    homeFlake = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        The string that will be used for the `NH_HOME_FLAKE` environment variable.
+
+        `NH_HOME_FLAKE` is used by nh as the default flake for performing `nh home` actions,
+        such as `nh home switch`. Setting this will take priority over the `flake` option.
+      '';
+    };
+
+    darwinFlake = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        The string that will be used for the `NH_DARWIN_FLAKE` environment variable.
+
+        `NH_DARWIN_FLAKE` is used by nh as the default flake for performing `nh darwin` actions,
+        such as `nh darwin switch`. Setting this will take priority over the `flake` option.
+      '';
+    };
+
     clean = {
       enable = lib.mkEnableOption "periodic garbage collection with nh clean all";
 
@@ -84,13 +117,44 @@ in
         assertion = (cfg.flake != null) -> !(lib.hasSuffix ".nix" cfg.flake);
         message = "nh.flake must be a directory, not a nix file";
       }
+      {
+        assertion = (cfg.osFlake != null) -> !(lib.hasSuffix ".nix" cfg.osFlake);
+        message = "nh.osFlake must be a directory, not a nix file";
+      }
+      {
+        assertion = (cfg.homeFlake != null) -> !(lib.hasSuffix ".nix" cfg.homeFlake);
+        message = "nh.homeFlake must be a directory, not a nix file";
+      }
+      {
+        assertion = (cfg.darwinFlake != null) -> !(lib.hasSuffix ".nix" cfg.darwinFlake);
+        message = "nh.darwinFlake must be a directory, not a nix file";
+      }
     ];
 
     environment = lib.mkIf cfg.enable {
       systemPackages = [ cfg.package ];
-      variables = lib.mkIf (cfg.flake != null) {
-        NH_FLAKE = cfg.flake;
-      };
+      variables = lib.mkMerge [
+        lib.mkIf
+        (cfg.flake != null)
+        {
+          NH_FLAKE = cfg.flake;
+        }
+        lib.mkIf
+        (cfg.osFlake != null)
+        {
+          NH_OS_FLAKE = cfg.osFlake;
+        }
+        lib.mkIf
+        (cfg.homeFlake != null)
+        {
+          NH_HOME_FLAKE = cfg.homeFlake;
+        }
+        lib.mkIf
+        (cfg.darwinFlake != null)
+        {
+          NH_DARWIN_FLAKE = cfg.darwinFlake;
+        }
+      ];
     };
 
     systemd = lib.mkIf cfg.clean.enable {
