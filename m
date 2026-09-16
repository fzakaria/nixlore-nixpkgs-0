From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] nixos/system: add coreutils toggle
Date: Wed, 16 Sep 2026 20:23:45 +0000
Message-ID: <564014.patch.9b1695ec2bb6@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/9b1695ec2bb69b2bd5f36d16d9ce2a41f3b97d75
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/system/alternatives.nix         | 48 +++++++++++++++++++
 .../system/service/init-system-eval-check.nix | 21 ++++++++
 3 files changed, 70 insertions(+)
 create mode 100644 nixos/modules/system/alternatives.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2007d687a229..d8d493616505 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1964,6 +1964,7 @@
   ./services/x11/xfs.nix
   ./services/x11/xscreensaver.nix
   ./services/x11/xserver.nix
+  ./system/alternatives.nix
   ./system/activation/activatable-system.nix
   ./system/activation/activation-script.nix
   ./system/activation/bootspec.nix
diff --git a/nixos/modules/system/alternatives.nix b/nixos/modules/system/alternatives.nix
new file mode 100644
index 000000000000..604f44cb3699
--- /dev/null
+++ b/nixos/modules/system/alternatives.nix
@@ -0,0 +1,48 @@
+# System-level alternatives: coreutils, libc, FHS compatibility.
+#
+# These options let the user replace GNU userland components (and, later,
+# libc) that NixOS uses by default, without changing any existing option.
+#
+# Step 7 of the project: the coreutils package.
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  coreutils' = config.system.coreutils;
+in
+{
+  _class = "nixos";
+
+  options.system.coreutils = lib.mkOption {
+    type = lib.types.nullOr lib.types.package;
+    default = null;
+    description = ''
+      Package to use in place of GNU coreutils for the system's environment
+      and for `system.build.coreutils`. When null (the default), GNU
+      coreutils (`pkgs.coreutils`) is used, exactly as in a stock NixOS
+      system.
+
+      When set:
+        - `system.build.coreutils` becomes the given package,
+        - the package is added to the system PATH (`environment.systemPackages`).
+
+      Examples: `pkgs.uutils-coreutils` or a custom busybox build.
+
+      Note: NixOS modules that already embed `pkgs.coreutils` absolute paths
+      keep them (they are part of their own evaluations). For a full,
+      dependency-wide override, set `nixpkgs.overlays` directly, e.g.
+      `nixpkgs.overlays = [ (final: prev: { coreutils = final.uutils-coreutils; }) ];`.
+    '';
+    example = lib.literalExpression "pkgs.uutils-coreutils";
+  };
+
+  config = lib.mkIf (coreutils' != null) {
+    environment.systemPackages = [ coreutils' ];
+
+    system.build.coreutils = coreutils';
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/system/service/init-system-eval-check.nix b/nixos/modules/system/service/init-system-eval-check.nix
index afa53f8b6e44..54b4665ba2a1 100644
--- a/nixos/modules/system/service/init-system-eval-check.nix
+++ b/nixos/modules/system/service/init-system-eval-check.nix
@@ -67,6 +67,22 @@ let
       }
     ];
   }).config;
+  coreutilsOverride = (import (root + "/nixos/lib/eval-config.nix") {
+    system = "x86_64-linux";
+    modules = [
+      ({ pkgs, ... }:
+      {
+        system.coreutils = pkgs.uutils-coreutils;
+        # irrelevant stuff
+        system.stateVersion = "25.05";
+        fileSystems."/" = {
+          device = "/test/dummy";
+          fsType = "auto";
+        };
+        boot.loader.grub.enable = false;
+      })
+    ];
+  }).config;
 in
 # default: systemd backend, exactly as before
 assert default.systemd.units ? "web.service";
@@ -108,4 +124,9 @@ assert dinitCompat.environment.systemPackages != [ ];
 assert dinitCompat.environment.etc ? "dinit.d/systemd-compat";
 assert builtins.match ".*systemd-compat-dbus.*" dinitCompat.environment.etc."dinit.d/systemd-compat".text != null;
 
+# coreutils toggle: system.build.coreutils and PATH replacement
+assert coreutilsOverride.system.build.coreutils.outPath != "";
+assert builtins.match ".*uutils-coreutils.*" coreutilsOverride.system.build.coreutils.name != null;
+assert builtins.match ".*uutils-coreutils.*" (builtins.unsafeDiscardStringContext (builtins.concatStringsSep " " (map (p: builtins.unsafeDiscardStringContext (p.name or "?")) coreutilsOverride.environment.systemPackages))) != null;
+
 "ok"
\ No newline at end of file
