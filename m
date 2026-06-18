From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/ratbagd: add extraDevices option and verbose option
Date: Thu, 18 Jun 2026 15:11:30 +0000
Message-ID: <533006.patch.1ec254e32a39@nixpkgs.nixlore.dev>
In-Reply-To: <533006@nixpkgs.nixlore.dev>
References: <533006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533006/commits/1ec254e32a391abf7773ac88eed59fb6ddbe7386
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added services.ratbagd.extraDevices to add extra device description files. Sometimes devices
are supported but upstream has not made a new release yet, so this makes
it easier for users to add their device quickly.

Added services.ratbagd.verbose to set log level.

Also added stdbuf -oL to ExecStart as a workaround for ratbagd not
line-buffering stdout.
---
 nixos/modules/services/hardware/ratbagd.nix | 63 +++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/nixos/modules/services/hardware/ratbagd.nix b/nixos/modules/services/hardware/ratbagd.nix
index d77a6e9f933b..c52c56a2772d 100644
--- a/nixos/modules/services/hardware/ratbagd.nix
+++ b/nixos/modules/services/hardware/ratbagd.nix
@@ -15,6 +15,34 @@ in
       enable = lib.mkEnableOption "ratbagd for configuring gaming mice";
 
       package = lib.mkPackageOption pkgs "libratbag" { };
+
+      verbose = lib.mkOption {
+        type = lib.types.enum [
+          "quiet"
+          "info"
+          "debug"
+          "raw"
+        ];
+        default = "info";
+        description = "Verbosity level";
+      };
+
+      extraDevices = lib.mkOption {
+        type = lib.types.attrsOf lib.types.str;
+        default = { };
+        example = lib.literalExpression ''
+          {
+            logitech-g700 = '''
+              [Device]
+              Name=Logitech G700
+              DeviceMatch=usb:046d:c06b
+              Driver=hidpp10
+              DeviceType=mouse
+            ''';
+          }
+        '';
+        description = "Additional device description files";
+      };
     };
   };
 
@@ -27,5 +55,40 @@ in
     services.dbus.packages = [ cfg.package ];
 
     systemd.packages = [ cfg.package ];
+
+    systemd.services.ratbagd = {
+      serviceConfig.ExecStart =
+        let
+          arg =
+            {
+              quiet = "--quiet";
+              info = "";
+              debug = "--verbose=debug";
+              raw = "--verbose=raw";
+            }
+            .${cfg.verbose};
+        in
+        # If stdout is not a TTY, ratbagd logging is not line buffered, so if
+        # it doesn't print a lot, you will never see anything. Run with
+        # stdbuf as a workaround.
+        [
+          ""
+          "${pkgs.coreutils}/bin/stdbuf -oL ${cfg.package}/bin/ratbagd ${arg}"
+        ];
+
+      environment.LIBRATBAG_DATA_DIR =
+        let
+          makeDev = name: text: lib.nameValuePair "${name}.device" (pkgs.writeText "${name}.device" text);
+        in
+        lib.mkIf (cfg.extraDevices != { }) (
+          pkgs.symlinkJoin {
+            name = "libratbag-devices";
+            paths = [
+              "${cfg.package}/share/libratbag"
+              (pkgs.linkFarm "libratbag-extra-devices" (lib.mapAttrs' makeDev cfg.extraDevices))
+            ];
+          }
+        );
+    };
   };
 }
