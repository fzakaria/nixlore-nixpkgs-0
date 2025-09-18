From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] digitalbitbox: deprecate EOL package, migrate to bitbox
Date: Thu, 18 Sep 2025 19:51:03 +0000
Message-ID: <444107.patch.16ee0156e235@nixpkgs.nixlore.dev>
In-Reply-To: <444107@nixpkgs.nixlore.dev>
References: <444107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444107/commits/16ee0156e235ffecc5415df42cacf91301f96d56
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DigitalBitBox hardware wallets have been End-of-Life since 2019.
ShiftCrypto recommends migrating to BitBox02 devices.

Changes:
- Add package alias from digitalbitbox to bitbox with deprecation warning
- Update hardware.digitalbitbox NixOS module with migration warnings
- Add new hardware.bitbox02 module for BitBox02 devices
- Remove obsolete package option, point to modern bitbox package
- Provide clear migration path for users

The old package will continue to work but show warnings to encourage
migration to the actively maintained bitbox package.

Resolves #266846
---
 maintainers/maintainer-list.nix          | 30 ------------------------
 nixos/modules/hardware/bitbox02.nix      | 23 ++++++++++++++++++
 nixos/modules/hardware/digitalbitbox.nix | 18 +++++++-------
 pkgs/top-level/aliases.nix               |  1 +
 4 files changed, 33 insertions(+), 39 deletions(-)
 create mode 100644 nixos/modules/hardware/bitbox02.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e6c8613ddea6..a8b4900b9807 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14475,40 +14475,10 @@
     keys = [ { fingerprint = "5BE4 98D5 1C24 2CCD C21A  4604 AC6F 4BA0 78E6 7833"; } ];
   };
   leona = {
-  lesbiannix = {
-    email = "lucy@c-base.org";
-    github = "lesbiannix";
-    githubId = 229589941;
-    name = "Lucy";
-  };
     email = "nix@leona.is";
-  lesbiannix = {
-    email = "lucy@c-base.org";
-    github = "lesbiannix";
-    githubId = 229589941;
-    name = "Lucy";
-  };
     github = "leona-ya";
-  lesbiannix = {
-    email = "lucy@c-base.org";
-    github = "lesbiannix";
-    githubId = 229589941;
-    name = "Lucy";
-  };
     githubId = 11006031;
-  lesbiannix = {
-    email = "lucy@c-base.org";
-    github = "lesbiannix";
-    githubId = 229589941;
-    name = "Lucy";
-  };
     name = "Leona Maroni";
-  lesbiannix = {
-    email = "lucy@c-base.org";
-    github = "lesbiannix";
-    githubId = 229589941;
-    name = "Lucy";
-  };
   };
   lesbiannix = {
     email = "lucy@c-base.org";
diff --git a/nixos/modules/hardware/bitbox02.nix b/nixos/modules/hardware/bitbox02.nix
new file mode 100644
index 000000000000..1477f15658c2
--- /dev/null
+++ b/nixos/modules/hardware/bitbox02.nix
@@ -0,0 +1,23 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.hardware.bitbox02;
+in
+{
+  options.hardware.bitbox02 = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = lib.mdDoc "Enable udev rules for BitBox02 hardware wallet.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ pkgs.bitbox ];
+    users.groups.plugdev = { };
+  };
+}
diff --git a/nixos/modules/hardware/digitalbitbox.nix b/nixos/modules/hardware/digitalbitbox.nix
index e34dcbe9fe2d..82af4f9b716a 100644
--- a/nixos/modules/hardware/digitalbitbox.nix
+++ b/nixos/modules/hardware/digitalbitbox.nix
@@ -13,19 +13,19 @@ in
     enable = lib.mkOption {
       type = lib.types.bool;
       default = false;
-      description = ''
-        Enables udev rules for Digital Bitbox devices.
-      '';
-    };
-
-    package = lib.mkPackageOption pkgs "digitalbitbox" {
-      extraDescription = ''
-        This can be used to install a package with udev rules that differ from the defaults.
+      description = lib.mdDoc ''
+        **DEPRECATED**: Enable udev rules for DigitalBitBox devices.
+        DigitalBitBox has been EOL since 2019.
+        Use `hardware.bitbox02.enable` for BitBox02 devices instead.
       '';
     };
   };
 
   config = lib.mkIf cfg.enable {
-    services.udev.packages = [ cfg.package ];
+    warnings = [
+      "hardware.digitalbitbox is deprecated. DigitalBitBox is EOL since 2019. Consider using hardware.bitbox02 instead."
+    ];
+
+    services.udev.packages = [ pkgs.bitbox ];
   };
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5cbd55605913..ee86c488b360 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -738,6 +738,7 @@ mapAliases {
   dfilemanager = throw "'dfilemanager' has been dropped as it was unmaintained"; # Added 2025-06-03
   dgsh = throw "'dgsh' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   dibbler = throw "dibbler was removed because it is not maintained anymore"; # Added 2024-05-14
+  digitalbitbox = lib.warnOnInstantiate "digitalbitbox has been deprecated since DigitalBitBox is EOL (End of Life) since 2019. Please use 'bitbox' instead." self.bitbox; # Added 2024-12-18
   dillong = throw "'dillong' has been removed, as upstream is abandoned since 2021-12-13. Use either 'dillo' or 'dillo-plus'. The latter integrates features from dillong."; # Added 2024-10-07
   dina-font-pcf = throw "'dina-font-pcf' has been renamed to/replaced by 'dina-font'"; # Converted to throw 2024-10-17
   directvnc = throw "'directvnc' has been removed as it was unmaintained upstream since 2015 and failed to build with gcc 14"; # Added 2025-05-17
