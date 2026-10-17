From: "sdupouy" <dupouy.mp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/kanata-config-aekeynox: init, replacing services.arsenik
Date: Sat, 17 Oct 2026 20:46:10 +0000
Message-ID: <575397.patch.877a26598e78@nixpkgs.nixlore.dev>
In-Reply-To: <575397@nixpkgs.nixlore.dev>
References: <575397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575397/commits/877a26598e788c95f6db5dd9937b475e9dd0490e
X-GitHub-Login: severindupouy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |   4 +
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/services/hardware/arsenik.nix   | 130 ---------
 .../hardware/kanata-config-aekeynox.nix       | 261 ++++++++++++++++++
 4 files changed, 266 insertions(+), 131 deletions(-)
 delete mode 100644 nixos/modules/services/hardware/arsenik.nix
 create mode 100644 nixos/modules/services/hardware/kanata-config-aekeynox.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8c05099cd3f1..537cc44944f2 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -245,6 +245,10 @@
   Apache-2.0 license of the source code and may not be redistributed; see the
   [upstream NOTICE](https://github.com/music-assistant/server/blob/5456607e50f70fe7b5d9446d6909121c8487f952/NOTICE).
 
+- `arsenik` has been renamed to `kanata-config-aekeynox` and updated to 0.4.0, following the upstream repository.
+  `services.arsenik` has been replaced by [`services.kanata-config-aekeynox`](#opt-services.kanata-config-aekeynox.enable),
+  whose options follow the sections of upstream's `kanata.kbd`; existing configurations must be migrated by hand.
+
 - [`services.freshrss`](#opt-services.freshrss.enable) blocks feeds on local and private networks, such as `127.0.0.1`, LAN or NAT64 addresses, by default since `freshrss` 1.30.0.
   Allow self-hosted feeds, for example from RSS-Bridge, with [](#opt-services.freshrss.internalHostAllowlist) or under *System configuration* in the web UI.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9c63050bf20a..c803d0c65624 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -693,7 +693,6 @@
   ./services/hardware/actkbd.nix
   ./services/hardware/amdgpu.nix
   ./services/hardware/argonone.nix
-  ./services/hardware/arsenik.nix
   ./services/hardware/asusd.nix
   ./services/hardware/auto-cpufreq.nix
   ./services/hardware/auto-epp.nix
@@ -721,6 +720,7 @@
   ./services/hardware/iptsd.nix
   ./services/hardware/irqbalance.nix
   ./services/hardware/joycond.nix
+  ./services/hardware/kanata-config-aekeynox.nix
   ./services/hardware/kanata.nix
   ./services/hardware/keyd.nix
   ./services/hardware/kmonad.nix
diff --git a/nixos/modules/services/hardware/arsenik.nix b/nixos/modules/services/hardware/arsenik.nix
deleted file mode 100644
index adbebe0937b2..000000000000
--- a/nixos/modules/services/hardware/arsenik.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{
-  lib,
-  config,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.arsenik;
-in
-{
-  options.services.arsenik = {
-    enable = lib.mkEnableOption "A 33-key layout that works with all keyboards.";
-    package = lib.mkPackageOption pkgs "kanata-config-aekeynox" { };
-    tap_timeout = lib.mkOption {
-      default = 200;
-      description = "The key must be pressed twice in XX ms to enable repetitions.";
-      type = lib.types.int;
-    };
-    hold_timeout = lib.mkOption {
-      default = 200;
-      description = "The key must be held XX ms to become a layer shift.";
-      type = lib.types.int;
-    };
-    long_hold_timeout = lib.mkOption {
-      default = 300;
-      description = "Slightly higher value for typing keys, to prevent unexpected hold effect.";
-      type = lib.types.int;
-    };
-    mac = lib.mkOption {
-      default = false;
-      description = "Original key arrangement on your keyboard: Mac or PC.";
-      type = lib.types.bool;
-    };
-    anglemod = lib.mkOption {
-      default = false;
-      description = ''
-        Choose here if you want to add an angle mod: ZXCVB are shifted to the left.
-        See https://colemakmods.github.io/ergonomic-mods/angle.html for more details.
-      '';
-      type = lib.types.bool;
-    };
-    wide = lib.mkOption {
-      default = false;
-      description = "The right hand is moved one key to the right.";
-      type = lib.types.bool;
-    };
-    lt = lib.mkOption {
-      default = false;
-      description = "Enable layer-taps.";
-      type = lib.types.bool;
-    };
-    hrm = lib.mkOption {
-      default = false;
-      description = "Enable homerow.";
-      type = lib.types.bool;
-    };
-    lafayette = lib.mkOption {
-      default = false;
-      description = "Add AltGr programmation layer like Ergo‑L";
-      type = lib.types.bool;
-    };
-    num = lib.mkOption {
-      default = false;
-      description = "Add NumRow layer";
-      type = lib.types.bool;
-    };
-    vim = lib.mkOption {
-      default = false;
-      description = "Navigation layer: ESDF or HJKL?";
-      type = lib.types.bool;
-    };
-    run = lib.mkOption {
-      default = "M-p";
-      description = "The keyboard shortcut of your application launcher.";
-      type = lib.types.str;
-    };
-    layout = lib.mkOption {
-      default = "ergol";
-      description = ''
-        Your keyboard layout. Possible values are:
-        ergol qwerty-lafayette qwerty azerty qwertz bepo optimot
-      '';
-      type = lib.types.str;
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    assertions = [
-      {
-        assertion = cfg.wide -> cfg.anglemod;
-        message = "service.arsenik.wide requires service.arsenik.anglemod";
-      }
-      {
-        assertion = cfg.hrm -> cfg.lt;
-        message = "service.arsenik.hrm requires service.arsenik.lt";
-      }
-    ];
-
-    services.kanata =
-      let
-        src = "${cfg.package}/share/arsenik";
-        defsrc = "${if cfg.mac then "mac" else "pc"}${if cfg.wide then "_wide" else ""}${
-          if cfg.anglemod then "_anglemod" else ""
-        }";
-        base = "base${if cfg.lt then "_lt" else ""}${if cfg.hrm then "_hrm" else ""}";
-        symbols = "symbols_${if cfg.lafayette then "lafayette" else "noop"}${
-          if cfg.num then "_num" else ""
-        }";
-        navigation = "navigation${if cfg.vim then "_vim" else ""}";
-        alias = "${cfg.layout}_${if cfg.mac then "mac" else "pc"}";
-      in
-      {
-        enable = true;
-        keyboards.arsenik.config = ''
-          (defvar
-            tap_timeout ${toString cfg.tap_timeout}
-            hold_timeout ${toString cfg.hold_timeout}
-            long_hold_timeout ${toString cfg.long_hold_timeout}
-          )
-          (include ${src}/defsrc/${defsrc}.kbd)
-          (include ${src}/deflayer/${base}.kbd)
-          (include ${src}/deflayer/${symbols}.kbd)
-          (include ${src}/deflayer/${navigation}.kbd)
-          (defalias run ${cfg.run})
-          (include ${src}/defalias/${alias}.kbd)
-        '';
-      };
-  };
-}
diff --git a/nixos/modules/services/hardware/kanata-config-aekeynox.nix b/nixos/modules/services/hardware/kanata-config-aekeynox.nix
new file mode 100644
index 000000000000..78bcffbe7beb
--- /dev/null
+++ b/nixos/modules/services/hardware/kanata-config-aekeynox.nix
@@ -0,0 +1,261 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.kanata-config-aekeynox;
+
+  src = "${cfg.package}/share/kanata-config-aekeynox";
+
+  removedArsenikOption =
+    name:
+    lib.mkRemovedOptionModule [ "services" "arsenik" name ] ''
+      services.arsenik has been replaced by services.kanata-config-aekeynox,
+      whose options follow the sections of upstream's kanata.kbd.
+      See the NixOS 26.11 release notes.
+    '';
+in
+{
+  imports = map removedArsenikOption [
+    "enable"
+    "package"
+    "tap_timeout"
+    "hold_timeout"
+    "long_hold_timeout"
+    "mac"
+    "anglemod"
+    "wide"
+    "lt"
+    "hrm"
+    "lafayette"
+    "num"
+    "vim"
+    "run"
+    "layout"
+  ];
+
+  options.services.kanata-config-aekeynox = {
+    enable = lib.mkEnableOption "the Arsenik keymap, implemented with kanata";
+
+    package = lib.mkPackageOption pkgs "kanata-config-aekeynox" { };
+
+    devices = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "/dev/input/by-id/usb-0000_0000-event-kbd" ];
+      description = ''
+        Paths to keyboard devices.
+
+        An empty list, the default value, lets kanata detect which
+        input devices are keyboards and intercept them all.
+      '';
+    };
+
+    geometry = lib.mkOption {
+      type = lib.types.enum [
+        "iso"
+        "ansi"
+      ];
+      default = "iso";
+      description = ''
+        Pick the configuration matching your keyboard:
+        ISO (a.k.a. 102/105 keys) or ANSI (a.k.a. 101/104 keys).
+        If the key next to the left Shift is `Z`, your keyboard is ANSI.
+      '';
+    };
+
+    fingerAssignment = lib.mkOption {
+      type = lib.types.enum [
+        "layout"
+        "layout_anglemod"
+        "layout_wide_anglemod"
+      ];
+      default = "layout";
+      description = ''
+        Angle-mods can be enabled here, i.e. ZXCVB can be shifted to the left.
+        More details here: <https://colemakmods.github.io/ergonomic-mods/angle.html>
+
+        - `layout`: standard finger assignment
+        - `layout_anglemod`: ZXCVB are shifted to the left
+        - `layout_wide_anglemod`: angle-mod + right hand shifted by one key
+      '';
+    };
+
+    flavor = lib.mkOption {
+      type = lib.types.enum [
+        "flavor_ez"
+        "flavor_tt"
+        "flavor_hrm"
+      ];
+      default = "flavor_ez";
+      description = ''
+        Dual keys can be enabled here:
+        - `EZ`: no dual keys
+          = standard keyboard behavior
+        - `TT`: thumb-taps
+          - the right thumb key brings the `Symbols` layer
+          - a long press on the space bar brings the `Navigation` layer
+          - a quick tap on the left/right thumb key makes Backspace/Enter
+        - `HRM`: thumb-taps + home row mods
+          - the left thumb key becomes Shift
+          - SDF/JKL become Meta/Ctrl/Alt when held
+
+        - `flavor_ez`: standard keyboard behavior
+        - `flavor_tt`: thumb taps
+        - `flavor_hrm`: thumb taps + home row mods
+
+        Note: the other layers are only reachable with `flavor_tt` or `flavor_hrm`.
+      '';
+    };
+
+    hostLayout = lib.mkOption {
+      type = lib.types.enum [
+        "qwerty"
+        "qwertz"
+        "azerty"
+        "lafayette"
+        "ergol"
+        "bepo"
+      ];
+      default = "qwerty";
+      description = ''
+        The whole `Symbols` layer and some `Navigation` shortcuts depend on the host
+        keyboard layout, i.e. the layout defined in your system settings.
+        Pick your aliases accordingly.
+      '';
+    };
+
+    base = lib.mkOption {
+      type = lib.types.enum [
+        "base"
+        "base/colemak"
+        "base/colemak_dh"
+        "base/dvorak"
+        "base/ergol"
+        "base/lafayette"
+      ];
+      default = "base";
+      description = ''
+        The `Base` layer can be either:
+        - the hardware layout (`base.kbd`)
+          => your keyboard follows the host layout (= default behavior),
+             which is defined in your system settings.
+        - an emulated layout (`base/*.kbd`)
+          => your keyboard follows this emulated layout instead of the host layout.
+          /!\ This works perfectly with ASCII layout such as QWERTY ANSI,
+              but has limitations with non-ASCII layouts.
+          /!\ Make sure that the expected host layout (e.g. QWERTY, AZERTY)
+              has been selected in `hostLayout`.
+
+        - `base`: no emulation
+        - `base/colemak`: QWERTY to Colemak
+        - `base/colemak_dh`: QWERTY to Colemak-DH
+        - `base/dvorak`: QWERTY to Dvorak
+        - `base/ergol`: AZERTY to Ergo-L
+        - `base/lafayette`: AZERTY to QWERTY-Lafayette
+      '';
+    };
+
+    symbols = lib.mkOption {
+      type = lib.types.enum [
+        "symbols"
+        "symbols_altgr"
+      ];
+      default = "symbols";
+      description = ''
+        Triggered by Sym (right thumb key).
+        - by default, brings a Symbols layer
+        - with the `altgr` variant, the right thumb key becomes AltGr/Option
+
+        - `symbols`: programming symbols
+        - `symbols_altgr`: AltGr/Option layer
+      '';
+    };
+
+    numbers = lib.mkOption {
+      type = lib.types.enum [
+        "numpad"
+        "numrow"
+      ];
+      default = "numpad";
+      description = ''
+        Triggered by Sym+Shift.
+
+        - `numpad`: right-hand numpad, like on the default Navigation layer
+        - `numrow`: numbers on the home row, Shift+numbers on the top row
+      '';
+    };
+
+    navigation = lib.mkOption {
+      type = lib.types.enum [
+        "navigation"
+        "navigation_vim"
+      ];
+      default = "navigation";
+      description = ''
+        Triggered by a long press on the spacebar.
+
+        - `navigation`: arrows on ESDF, NumPad under the right hand
+        - `navigation_vim`: arrows on HJKL, advanced keys under the left hand
+      '';
+    };
+
+    tappingTerm = lib.mkOption {
+      type = lib.types.ints.positive;
+      default = 300;
+      description = ''
+        Minimum press time (ms) for "tap-preferred" dual keys: Nav and homerow mods.
+        Below this value, these keys just produce Space or a homerow letter.
+        Keep this value high if you struggle with home row mods.
+      '';
+    };
+
+    holdingTerm = lib.mkOption {
+      type = lib.types.ints.positive;
+      default = 150;
+      description = ''
+        Maximum press time (ms) for "hold-preferred" dual keys: Enter and Backspace.
+        Above this value, these keys just behave as modifiers (Shift and Symbols).
+        Keep this value low if you trigger Enter by mistake.
+      '';
+    };
+
+    quickTap = lib.mkOption {
+      type = lib.types.ints.positive;
+      default = 200;
+      description = "Maximum time (ms) for a double key press to enable repetitions.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.kanata = {
+      enable = true;
+      keyboards.aekeynox = {
+        inherit (cfg) devices;
+        extraDefCfg = "process-unmapped-keys yes";
+        config = ''
+          (defvar
+            TAPPING_TERM ${toString cfg.tappingTerm}
+            HOLDING_TERM ${toString cfg.holdingTerm}
+            QUICK_TAP ${toString cfg.quickTap}
+            HM1 lalt
+            HM2 lctl
+            HM3 lmet
+          )
+          (include ${src}/defsrc/${cfg.geometry}.kbd)
+          (include ${src}/defsrc/${cfg.fingerAssignment}.kbd)
+          (include ${src}/defcfg/${cfg.flavor}.kbd)
+          (include ${src}/defalias/${cfg.hostLayout}.kbd)
+          (include ${src}/deflayer/${cfg.base}.kbd)
+          (include ${src}/deflayer/${cfg.symbols}.kbd)
+          (include ${src}/deflayer/numlock.kbd)
+          (include ${src}/deflayer/${cfg.numbers}.kbd)
+          (include ${src}/deflayer/${cfg.navigation}.kbd)
+          (include ${src}/deflayer/funmedia.kbd)
+        '';
+      };
+    };
+  };
+}
