From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fw-fanctrl: set default strategies
Date: Sat, 19 Jul 2025 20:52:11 +0000
Message-ID: <426756.patch.bb46a076993c@nixpkgs.nixlore.dev>
In-Reply-To: <426756@nixpkgs.nixlore.dev>
References: <426756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426756/commits/bb46a076993c3b936033764dc523584f76132175
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixes #426282

- current implementation breaks generation of strategies,
  when strategies are not defined by user.

- minimal working config with `strategies.default = null`:
```nix
  hardware.fw-fanctrl = {
    enable = true;
    config.strategies = { };
  };
```

- User should be able to start the service, when only `hardware.fw-fanctrl.enable`
  is enabled.
---
 nixos/modules/hardware/fw-fanctrl.nix | 72 +++++++++++++--------------
 1 file changed, 35 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index 27ab50be3179..6cb7aa307bd3 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -48,51 +48,49 @@ in
           };
 
           strategies = lib.mkOption {
-            default = null;
+            default = { };
             description = ''
               Additional strategies which can be used by fw-fanctrl
             '';
-            type = lib.types.nullOr (
-              lib.types.attrsOf (
-                lib.types.submodule {
-                  options = {
-                    fanSpeedUpdateFrequency = lib.mkOption {
-                      type = lib.types.ints.unsigned;
-                      default = 5;
-                      description = "How often the fan speed should be updated in seconds";
-                    };
-
-                    movingAverageInterval = lib.mkOption {
-                      type = lib.types.ints.unsigned;
-                      default = 25;
-                      description = "Interval (seconds) of the last temperatures to use to calculate the average temperature";
-                    };
+            type = lib.types.attrsOf (
+              lib.types.submodule {
+                options = {
+                  fanSpeedUpdateFrequency = lib.mkOption {
+                    type = lib.types.ints.unsigned;
+                    default = 5;
+                    description = "How often the fan speed should be updated in seconds";
+                  };
 
-                    speedCurve = lib.mkOption {
-                      default = [ ];
-                      description = "How should the speed curve look like";
-                      type = lib.types.listOf (
-                        lib.types.submodule {
-                          options = {
-                            temp = lib.mkOption {
-                              type = lib.types.int;
-                              default = 0;
-                              description = "Temperature in °C at which the fan speed should be changed";
-                            };
+                  movingAverageInterval = lib.mkOption {
+                    type = lib.types.ints.unsigned;
+                    default = 25;
+                    description = "Interval (seconds) of the last temperatures to use to calculate the average temperature";
+                  };
 
-                            speed = lib.mkOption {
-                              type = lib.types.ints.between 0 100;
-                              default = 0;
-                              description = "Percent how fast the fan should run at";
-                            };
+                  speedCurve = lib.mkOption {
+                    default = [ ];
+                    description = "How should the speed curve look like";
+                    type = lib.types.listOf (
+                      lib.types.submodule {
+                        options = {
+                          temp = lib.mkOption {
+                            type = lib.types.int;
+                            default = 0;
+                            description = "Temperature in °C at which the fan speed should be changed";
+                          };
 
+                          speed = lib.mkOption {
+                            type = lib.types.ints.between 0 100;
+                            default = 0;
+                            description = "Percent how fast the fan should run at";
                           };
-                        }
-                      );
-                    };
+
+                        };
+                      }
+                    );
                   };
-                }
-              )
+                };
+              }
             );
           };
         };
