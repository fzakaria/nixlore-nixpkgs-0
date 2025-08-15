From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fw-fanctrl: support decimal temperature values
Date: Fri, 15 Aug 2025 13:34:25 +0000
Message-ID: <433987.patch.8c8dc36a99bb@nixpkgs.nixlore.dev>
In-Reply-To: <433987@nixpkgs.nixlore.dev>
References: <433987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433987/commits/8c8dc36a99bbd234a108ebf27924e2d09b2a9d74
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fw-fanctrl JSON schema accepts temperature values as numbers with up
to 2 decimal places (e.g., 34.56), but the NixOS module only accepted
integers. This change adds support for decimal temperatures while
avoiding floating-point precision issues.
---
 nixos/modules/hardware/fw-fanctrl.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index 7c4413cdc05c..42280ad1040b 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -7,6 +7,25 @@
 let
   configFormat = pkgs.formats.json { };
   cfg = config.hardware.fw-fanctrl;
+
+  # Validate temperature string format and range
+  isValidTemperatureString =
+    s:
+    builtins.match "^[0-9]+(\\.[0-9]{1,2})?$" s != null
+    && (builtins.fromJSON s) >= 0
+    && (builtins.fromJSON s) <= 100;
+
+  # Temperature type that accepts integers or strings with up to 2 decimal places
+  # Strings are automatically converted to numbers using coercedTo
+  temperatureType =
+    lib.types.either (lib.types.ints.between 0 100) (
+      lib.types.coercedTo (lib.types.addCheck lib.types.str isValidTemperatureString) (
+        s: builtins.fromJSON s
+      ) lib.types.number
+    )
+    // {
+      description = "temperature in °C between 0 and 100 (integer or decimal string like \"34.56\")";
+    };
 in
 {
   options.hardware.fw-fanctrl = {
@@ -71,9 +90,9 @@ in
                       lib.types.submodule {
                         options = {
                           temp = lib.mkOption {
-                            type = lib.types.int;
+                            type = temperatureType;
                             default = 0;
-                            description = "Temperature in °C at which the fan speed should be changed";
+                            description = "Temperature in °C between 0-100 (integer or string with up to 2 decimal places, e.g., 35 or \"34.56\")";
                           };
 
                           speed = lib.mkOption {
