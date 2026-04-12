From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/systemd: use types.record for systemd.units.<name>
Date: Sun, 12 Apr 2026 07:41:58 +0000
Message-ID: <509197.patch.94c8cb52a262@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197/commits/94c8cb52a262f856ec59a16cdc1f5936bd72f387
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The low-level unit-file option (shared by systemd.units,
systemd.user.units and boot.initrd.systemd.units) instantiates a full
module fixpoint per unit just to fill in `name` and the rendered
`unit` derivation. A minimal NixOS system already carries ~80 of these
and every high-level .services/.timers entry adds one more.

Replacing the element submodule with a flat types.record removes the
per-instance module-system overhead while producing a byte-identical
etc/systemd/system (system .drv hash unchanged).

Minimal system: -96k thunks, -69k calls, -6MB heap.
+400 synthetic units: -585k thunks, -417k calls, -36MB heap,
~4.5% faster -A system instantiation.
---
 nixos/lib/systemd-types.nix | 118 +++++++++++++++++++++++++++++++++---
 1 file changed, 109 insertions(+), 9 deletions(-)

diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
index f156beebf359..b4735e3ac706 100644
--- a/nixos/lib/systemd-types.nix
+++ b/nixos/lib/systemd-types.nix
@@ -8,6 +8,7 @@ let
   inherit (systemdUtils.lib)
     automountConfig
     makeUnit
+    unitNameType
     mountConfig
     pathConfig
     sliceConfig
@@ -20,7 +21,6 @@ let
     ;
 
   inherit (systemdUtils.unitOptions)
-    concreteUnitOptions
     stage1AutomountOptions
     stage1CommonUnitOptions
     stage1MountOptions
@@ -116,16 +116,116 @@ in
 
 {
   units = attrsOf (
-    submodule (
-      { name, config, ... }:
-      {
-        options = concreteUnitOptions;
-        config = {
+    lib.types.record {
+      declarations = [ ./systemd-unit-options.nix ];
+      description = "systemd unit";
+      fields = {
+
+        enable = {
+          type = lib.types.bool;
+          default = true;
+          description = ''
+            If set to false, this unit will be a symlink to
+            /dev/null. This is primarily useful to prevent specific
+            template instances
+            (e.g. `serial-getty@ttyS0`) from being
+            started. Note that `enable=true` does not
+            make a unit start by default at boot; if you want that, see
+            `wantedBy`.
+          '';
+        };
+
+        name = {
+          type = lib.types.str;
+          description = ''
+            The name of this systemd unit, including its extension.
+            This can be used to refer to this unit from other systemd units.
+          '';
+        };
+
+        overrideStrategy = {
+          type = lib.types.enum [
+            "asDropinIfExists"
+            "asDropin"
+          ];
+          default = "asDropinIfExists";
+          description = ''
+            Defines how unit configuration is provided for systemd:
+
+            `asDropinIfExists` creates a unit file when no unit file is provided by the package
+            otherwise it creates a drop-in file named `overrides.conf`.
+
+            `asDropin` creates a drop-in file named `overrides.conf`.
+            Mainly needed to define instances for systemd template units (e.g. `systemd-nspawn@mycontainer.service`).
+
+            See also {manpage}`systemd.unit(5)`.
+          '';
+        };
+
+        requiredBy = {
+          type = lib.types.listOf unitNameType;
+          default = [ ];
+          description = ''
+            Units that require (i.e. depend on and need to go down with) this unit.
+            As discussed in the `wantedBy` option description this also creates
+            `.requires` symlinks automatically.
+          '';
+        };
+
+        upheldBy = {
+          type = lib.types.listOf unitNameType;
+          default = [ ];
+          description = ''
+            Keep this unit running as long as the listed units are running. This is a continuously
+            enforced version of wantedBy.
+          '';
+        };
+
+        wantedBy = {
+          type = lib.types.listOf unitNameType;
+          default = [ ];
+          description = ''
+            Units that want (i.e. depend on) this unit. The default method for
+            starting a unit by default at boot time is to set this option to
+            `["multi-user.target"]` for system services. Likewise for user units
+            (`systemd.user.<name>.*`) set it to `["default.target"]` to make a unit
+            start by default when the user `<name>` logs on.
+
+            This option creates a `.wants` symlink in the given target that exists
+            statelessly without the need for running `systemctl enable`.
+            The `[Install]` section described in {manpage}`systemd.unit(5)` however is
+            not supported because it is a stateful process that does not fit well
+            into the NixOS design.
+          '';
+        };
+
+        aliases = {
+          type = lib.types.listOf unitNameType;
+          default = [ ];
+          description = "Aliases of that unit.";
+        };
+
+        text = {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = "Text of this systemd unit.";
+        };
+
+        unit = {
+          type = lib.types.unspecified;
+          internal = true;
+          description = "The generated unit.";
+        };
+
+      };
+
+      finalise =
+        { name, self, ... }:
+        {
           name = mkDefault name;
-          unit = mkDefault (makeUnit name config);
+          unit = mkDefault (makeUnit name self);
         };
-      }
-    )
+    }
   );
 
   services = attrsOf (submodule [
