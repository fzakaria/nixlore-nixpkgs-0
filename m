From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/activation: warn about deprecated activation scripts
Date: Fri, 28 Aug 2026 09:28:38 +0000
Message-ID: <557322.patch.e5bdf22eebf7@nixpkgs.nixlore.dev>
In-Reply-To: <557322@nixpkgs.nixlore.dev>
References: <557322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557322/commits/e5bdf22eebf77e6cc6782d4c1d12c99a8aaabc6c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828092838.gIdGy3snjNt9i9dn0C9TDV-kMN04cHnaCLACUqrQj04@z>

Activation scripts are deprecated, see #475305. Warn about any
non-empty script in system.activationScripts that is not on the
exemption list of scripts still defined by NixOS itself.

The exemption list lives in a dedicated module with an OWNERS entry, so
additions to it get flagged in review. The list should only ever
shrink.
---
 ci/OWNERS                                     |  1 +
 .../manual/release-notes/rl-2705.section.md   |  3 ++
 nixos/modules/module-list.nix                 |  1 +
 .../restrict-activation-scripts.nix           | 45 +++++++++++++++++++
 4 files changed, 50 insertions(+)
 create mode 100644 nixos/modules/system/activation/restrict-activation-scripts.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 4d148479f9f1..562c173bdc11 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -118,6 +118,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /nixos/lib/eval-config.nix                            @infinisil
 /nixos/modules/misc/ids.nix                           @R-VdP
 /nixos/modules/system/activation/bootspec.nix         @grahamc @cole-h @raitobezarius
+/nixos/modules/system/activation/restrict-activation-scripts.nix @R-VdP
 /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
 
 # NixOS Render Docs
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..af12c9080d04 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -44,6 +44,9 @@
   - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
   - `nemo-seahorse` is now a Nemo action instead of a Nemo extension. Install it directly with `environment.systemPackages` instead of overriding `nemo-with-extensions`.
 
+- Activation scripts (`system.activationScripts`) are deprecated and now emit a warning.
+  See [the tracking issue](https://github.com/NixOS/nixpkgs/issues/475305) for alternative approaches.
+
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8640bb985aac..852e0b03cfb4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2006,6 +2006,7 @@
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
