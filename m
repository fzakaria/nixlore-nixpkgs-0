From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/activation: warn about deprecated activation scripts
Date: Fri, 28 Aug 2026 09:28:38 +0000
Message-ID: <557322.patch.594e05d850a2@nixpkgs.nixlore.dev>
In-Reply-To: <557322@nixpkgs.nixlore.dev>
References: <557322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557322/commits/594e05d850a2da7c22cd1e47da3160c20311418c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Activation scripts are deprecated, see #475305. Warn about any
non-empty script in system.activationScripts that is not on the
exemption list of scripts still defined by NixOS itself.

The exemption list lives in a dedicated module with an OWNERS entry, so
additions to it get flagged in review. The list should only ever
shrink.
---
 ci/OWNERS                                     |  1 +
 .../manual/release-notes/rl-2611.section.md   |  3 ++
 nixos/modules/module-list.nix                 |  1 +
 .../restrict-activation-scripts.nix           | 45 +++++++++++++++++++
 4 files changed, 50 insertions(+)
 create mode 100644 nixos/modules/system/activation/restrict-activation-scripts.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index b5a9bbfdcdf0..83c8f3ce1ba7 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -116,6 +116,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /nixos/lib/eval-config.nix                            @infinisil
 /nixos/modules/misc/ids.nix                           @R-VdP
 /nixos/modules/system/activation/bootspec.nix         @grahamc @cole-h @raitobezarius
+/nixos/modules/system/activation/restrict-activation-scripts.nix @R-VdP
 /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
 
 # NixOS Render Docs
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 496e5eb33a5c..8e81cf7ec41c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -229,6 +229,9 @@
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
+- Activation scripts (`system.activationScripts`) are deprecated and now emit a warning.
+  See [the tracking issue](https://github.com/NixOS/nixpkgs/issues/475305) for alternative approaches.
+
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4587363a2993..a9007d2bb6bc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1955,6 +1955,7 @@
   ./system/activation/bootspec.nix
   ./system/activation/nixos-init.nix
   ./system/activation/pre-switch-check.nix
+  ./system/activation/restrict-activation-scripts.nix
   ./system/activation/specialisation.nix
   ./system/activation/switchable-system.nix
   ./system/activation/top-level.nix
diff --git a/nixos/modules/system/activation/restrict-activation-scripts.nix b/nixos/modules/system/activation/restrict-activation-scripts.nix
new file mode 100644
index 000000000000..1955c043eac8
--- /dev/null
+++ b/nixos/modules/system/activation/restrict-activation-scripts.nix
@@ -0,0 +1,45 @@
+# Activation scripts are deprecated, see
+# https://github.com/NixOS/nixpkgs/issues/475305
+#
+# This module warns about any activation script that is not on the
+# exemption list below. The list contains the scripts that are still
+# defined by NixOS itself, it should only ever shrink. Do NOT add new
+# entries, add a systemd unit instead.
+#
+# The warning will eventually become an assertion.
+{ config, lib, ... }:
+
+let
+  exemptions = [
+    "binsh"
+    "etc"
+    "groups"
+    "hashes"
+    "modprobe"
+    "specialfs"
+    "udevd"
+    "users"
+    "usrbinenv"
+  ];
+
+  scriptText = value: if lib.isString value then value else value.text;
+
+  offenders = lib.attrNames (
+    lib.filterAttrs (name: value: !(lib.elem name exemptions) && scriptText value != "") (
+      lib.removeAttrs config.system.activationScripts [ "script" ]
+    )
+  );
+in
+
+{
+  meta.maintainers = with lib.maintainers; [ rvdp ];
+
+  config = {
+    warnings = lib.optional (offenders != [ ]) ''
+      Activation scripts are deprecated and will be removed soon.
+      See https://github.com/NixOS/nixpkgs/issues/475305 for alternatives.
+      The following activation scripts are defined:
+      ${lib.concatMapStringsSep "\n" (name: "- system.activationScripts.${name}") offenders}
+    '';
+  };
+}
