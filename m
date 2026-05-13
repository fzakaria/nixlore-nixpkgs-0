From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i3lock: drop special treatment of u2f support
Date: Wed, 13 May 2026 00:15:02 +0000
Message-ID: <519589.patch.cb0d65eb3d91@nixpkgs.nixlore.dev>
In-Reply-To: <519589@nixpkgs.nixlore.dev>
References: <519589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519589/commits/cb0d65eb3d91903682b6d966c1a3ce991d13f281
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/i3lock.nix | 24 ------------------------
 1 file changed, 24 deletions(-)

diff --git a/nixos/modules/programs/i3lock.nix b/nixos/modules/programs/i3lock.nix
index 79b62635a454..b5f0a3e9149a 100644
--- a/nixos/modules/programs/i3lock.nix
+++ b/nixos/modules/programs/i3lock.nix
@@ -19,21 +19,6 @@ in
       enable = lib.mkEnableOption "i3lock";
       package = lib.mkPackageOption pkgs "i3lock" {
         example = "i3lock-color";
-        extraDescription = ''
-          ::: {.note}
-          The i3lock package must include a i3lock file or link in its out directory in order for the u2fSupport option to work correctly.
-          :::
-        '';
-      };
-      u2fSupport = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        example = true;
-        description = ''
-          Whether to enable U2F support in the i3lock program.
-          U2F enables authentication using a hardware device, such as a security key.
-          When U2F support is enabled, the i3lock program will set the setuid bit on the i3lock binary and enable the pam u2f service,
-        '';
       };
     };
   };
@@ -44,15 +29,6 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    security.wrappers.i3lock = lib.mkIf cfg.u2fSupport {
-      setuid = true;
-      owner = "root";
-      group = "root";
-      source = "${cfg.package.out}/bin/i3lock";
-    };
-
-    security.pam.services.i3lock.u2f.enable = cfg.u2fSupport;
-
   };
 
 }
