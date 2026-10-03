From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/systemd: default to the kernel's systemd package
Date: Sat, 03 Oct 2026 15:08:09 +0000
Message-ID: <569868.patch.2e6d0f31866c@nixpkgs.nixlore.dev>
In-Reply-To: <569868@nixpkgs.nixlore.dev>
References: <569868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569868/commits/2e6d0f31866c1ba1935e4b3a445a385a56d6df28
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take systemd.package from boot.kernelPackages so the BPF programs
(nsresourced, mountfsd, networkd) are built against the kernel that runs.

Enable the nsresourced/mountfsd units when the package provides them.

If the kernel package set has no systemd, it fallbacks to pkgs.systemd.
---
 .../manual/release-notes/rl-2611.section.md   |  8 ++++++++
 nixos/modules/system/boot/systemd.nix         | 20 ++++++++++++++++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8bc0d52dcaf5..1c2fada195d4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -150,6 +150,14 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The default {option}`systemd.package` is now taken from
+  {option}`boot.kernelPackages` (`config.boot.kernelPackages.systemd`), so that
+  systemd's BPF programs are compiled against the kernel they will run on. This
+  enables `systemd-nsresourced` and `systemd-mountfsd`. Kernel package sets
+  without a `systemd` attribute still fall back to `pkgs.systemd`.
+  Overriding {option}`systemd.package` keeps working and is still the way to pin
+  a specific systemd.
+
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a2078f1ce456..177b5098d7d3 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -222,6 +222,14 @@ let
     "systemd-repart@.service"
     "systemd-repart.socket"
   ]
+  ++ optionals cfg.package.withNsresourced [
+    "systemd-nsresourced.service"
+    "systemd-nsresourced.socket"
+  ]
+  ++ optionals cfg.package.withMountfsd [
+    "systemd-mountfsd.service"
+    "systemd-mountfsd.socket"
+  ]
   ++ [
     "systemd-exit.service"
     "systemd-update-done.service"
@@ -259,7 +267,17 @@ in
 
   options.systemd = {
 
-    package = mkPackageOption pkgs "systemd" { };
+    package = mkOption {
+      type = types.package;
+      default = config.boot.kernelPackages.systemd or pkgs.systemd;
+      defaultText = literalExpression "config.boot.kernelPackages.systemd";
+      description = ''
+        systemd package to use. Defaults to the one built against
+        {option}`boot.kernelPackages`, so that its BPF programs are compiled
+        against the running kernel; falls back to `pkgs.systemd` when the
+        kernel package set has no `systemd`.
+      '';
+    };
 
     enableStrictShellChecks = mkEnableOption "" // {
       description = ''
