From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/speechd: add submodules the rest of spd modules
Date: Mon, 13 Jul 2026 17:57:38 +0000
Message-ID: <541549.patch.ded6507b37b9@nixpkgs.nixlore.dev>
In-Reply-To: <541549@nixpkgs.nixlore.dev>
References: <541549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541549/commits/ded6507b37b9127415203cd8c32a320a417ecc5c
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../speechd-modules/baratinoo.nix             | 32 +++++++++++++
 .../accessibility/speechd-modules/cicero.nix  | 31 ++++++++++++
 .../accessibility/speechd-modules/dtk.nix     | 31 ++++++++++++
 .../accessibility/speechd-modules/epos.nix    | 47 ++++++++++++++++++
 .../accessibility/speechd-modules/kali.nix    | 47 ++++++++++++++++++
 .../speechd-modules/llia-phon.nix             | 46 ++++++++++++++++++
 .../accessibility/speechd-modules/mimic3.nix  | 32 +++++++++++++
 .../speechd-modules/openjtalk.nix             | 48 +++++++++++++++++++
 .../accessibility/speechd-modules/swift.nix   | 31 ++++++++++++
 .../accessibility/speechd-modules/voxin.nix   | 32 +++++++++++++
 .../services/accessibility/speechd.nix        | 10 ++++
 11 files changed, 387 insertions(+)
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/baratinoo.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/cicero.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/dtk.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/epos.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/kali.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/llia-phon.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/mimic3.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/openjtalk.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/swift.nix
 create mode 100644 nixos/modules/services/accessibility/speechd-modules/voxin.nix

diff --git a/nixos/modules/services/accessibility/speechd-modules/baratinoo.nix b/nixos/modules/services/accessibility/speechd-modules/baratinoo.nix
new file mode 100644
index 000000000000..0d9748ca8607
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/baratinoo.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Baratinoo text to speech output module";
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO Delete if Baratinoo gets packaged in Nixpkgs
+  visible = false;
+  displayName = "Baratinoo";
+  binary = "sd_baratinoo";
+  confFile = "baratinoo.conf";
+
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/cicero.nix b/nixos/modules/services/accessibility/speechd-modules/cicero.nix
new file mode 100644
index 000000000000..93f13a38f531
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/cicero.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Cicero text to speech output module";
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO Delete if Cicero gets packaged in Nixpkgs
+  visible = false;
+  displayName = "Cicero";
+  binary = "sd_cicero";
+  confFile = "cicero.conf";
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/dtk.nix b/nixos/modules/services/accessibility/speechd-modules/dtk.nix
new file mode 100644
index 000000000000..d6d492718bbc
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/dtk.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "DTK text to speech output module";
+
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # Dtk is not packaged in Nixpkgs
+  visible = false;
+  displayName = "DTK";
+  confFile = "dtk-generic.conf";
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/epos.nix b/nixos/modules/services/accessibility/speechd-modules/epos.nix
new file mode 100644
index 000000000000..bbd17cd013ce
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/epos.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Epos text to speech output module";
+
+      # TODO use mkPackageOption if Epos is packaged
+      package = mkOption {
+        type = lib.types.nullOr lib.types.package;
+        default = pkgs.epos or null;
+        defaultText = "pkgs.epos";
+        description = ''
+          The Epos text-to-spech package to use.
+
+          Since `epos` is not yet in nixpkgs, you must override this
+          with your own derivation (or a package from an overlay) if you
+          want to enable the module.
+        '';
+        example = "pkgs.epos";
+      };
+
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO remove if Epos is packaged in Nixpkgs
+  visible = false;
+  displayName = "Epos";
+  confFile = "epos-generic.conf";
+
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/kali.nix b/nixos/modules/services/accessibility/speechd-modules/kali.nix
new file mode 100644
index 000000000000..80912f0836c6
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/kali.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Kali text to speech output module";
+
+      # TODO use mkPackageOption if Kali is packaged
+      package = mkOption {
+        type = lib.types.nullOr lib.types.package;
+        default = pkgs.kali or null;
+        defaultText = "pkgs.kali";
+        description = ''
+          The Kali text-to-spech package to use.
+
+          Since `kali` is not yet in nixpkgs, you must override this
+          with your own derivation (or a package from an overlay) if you
+          want to enable the module.
+        '';
+        example = "pkgs.kali";
+      };
+
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO remove if Kali is packaged in Nixpkgs.
+  visible = false;
+  displayName = "Kali";
+  binary = "sd_kali";
+  confFile = "kali.conf";
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/llia-phon.nix b/nixos/modules/services/accessibility/speechd-modules/llia-phon.nix
new file mode 100644
index 000000000000..145ba637b17c
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/llia-phon.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Llia Phon text to speech output module";
+
+      # TODO use mkPackageOption if Llia Phon gets packaged
+      package = mkOption {
+        type = lib.types.nullOr lib.types.package;
+        default = pkgs.llia-phon or null;
+        defaultText = "pkgs.llia-phon";
+        description = ''
+          The Llia Phon text-to-spech package to use.
+
+          Since `llia-phon` is not yet in nixpkgs, you must override this
+          with your own derivation (or a package from an overlay) if you
+          want to enable the module.
+        '';
+        example = "pkgs.llia-phon";
+      };
+
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO remove if Llia Phon is packaged in Nixpkgs.
+  visible = false;
+  displayName = "Llia Phon";
+  confFile = "llia_phon-generic.conf";
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/mimic3.nix b/nixos/modules/services/accessibility/speechd-modules/mimic3.nix
new file mode 100644
index 000000000000..df7f684ee895
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/mimic3.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Mimic3 text to speech output module";
+
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO delete if mimic3 is packaged in nixpkgs
+  visible = false;
+  displayName = "Mimic 3";
+  confFile = "mimic3-generic.conf";
+
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/openjtalk.nix b/nixos/modules/services/accessibility/speechd-modules/openjtalk.nix
new file mode 100644
index 000000000000..def07aa8ef00
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/openjtalk.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  pkgs,
+  mkPackageOption,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Open JTalk text to speech output module";
+
+      # TODO use mkPackageOption when Open JTalk is packaged
+      package = mkOption {
+        type = lib.types.nullOr lib.types.package;
+        default = pkgs.openjtalk or null; # safe even if attr doesn't exist
+        defaultText = "pkgs.openjtalk";
+        description = ''
+          The Open JTalk package to use.
+
+          Since `openjtalk` is not yet in nixpkgs, you must override this
+          with your own derivation (or a package from an overlay) if you
+          want to enable the module.
+        '';
+        example = "pkgs.openjtalk";
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO remove if Open JTalk is packaged in Nixpkgs
+  visible = false;
+  displayName = "Open JTalk";
+  binary = "sd_openjtalk";
+  confFile = "openjtalk.conf";
+
+  generateEtc =
+    modCfg:
+    lib.optionalAttrs modCfg.enable {
+      "speech-dispatcher/modules/openjtalk.conf".text =
+        (builtins.readFile "${pkgs.speechd}/etc/speech-dispatcher/modules/${modCfg.confFile}")
+        + "\n"
+        + modCfg.extraConfig;
+    };
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/swift.nix b/nixos/modules/services/accessibility/speechd-modules/swift.nix
new file mode 100644
index 000000000000..7c3cd37e23d9
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/swift.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Swift text to speech output module";
+
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO delete if SwiftTTS is packaged in Nixpkgs.
+  visible = false;
+  displayName = "SwiftTTS";
+  confFile = "swift-generic.conf";
+}
diff --git a/nixos/modules/services/accessibility/speechd-modules/voxin.nix b/nixos/modules/services/accessibility/speechd-modules/voxin.nix
new file mode 100644
index 000000000000..0af2bf340200
--- /dev/null
+++ b/nixos/modules/services/accessibility/speechd-modules/voxin.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  pkgs,
+  mkEnableOption,
+  mkOption,
+  mkExtraConfigOption,
+  ...
+}:
+{
+  type = lib.types.submodule {
+    options = {
+      enable = mkEnableOption "Voxin text to speech output module";
+
+      debug = mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable debug output.
+        '';
+        example = true;
+      };
+
+      extraConfig = mkExtraConfigOption { };
+    };
+  };
+
+  # TODO remove if mkPackageOption if Voxin is packaged
+  visible = false;
+  displayName = "Voxin";
+  binary = "sd_voxin";
+  confFile = "voxin.conf";
+}
diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
index ad2cf4bbadc7..1fe3f5d1cb05 100644
--- a/nixos/modules/services/accessibility/speechd.nix
+++ b/nixos/modules/services/accessibility/speechd.nix
@@ -80,11 +80,21 @@ let
           )
           {
             # keep-sorted start case=no
+            baratinoo = "baratinoo";
+            cicero = "cicero";
+            dtk = "dtk";
+            epos = "epos";
             espeakNg = "espeak-ng";
             festival = "festival";
             flite = "flite";
+            kali = "kali";
+            lliaPhon = "llia-phon";
             mary = "mary";
+            mimic3 = "mimic3";
+            openjtalk = "openjtalk";
             pico = "pico";
+            swift = "swift";
+            voxin = "voxin";
             #keep-sorted end
           };
       binaryFor =
