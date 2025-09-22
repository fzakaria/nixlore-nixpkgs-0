From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/config/lix: init
Date: Mon, 22 Sep 2025 13:21:35 +0000
Message-ID: <445223.patch.120df33acc69@nixpkgs.nixlore.dev>
In-Reply-To: <445223@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223/commits/120df33acc6912f0243b70e9776ca7d3312d7c04
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This initialize a Lix module to handle using fully Lix on a NixOS
system.

Change-Id: Iac8e082f76b45149fd466bb93d4ab0a2c2986961
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/config/lix.nix  | 74 +++++++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix |  1 +
 2 files changed, 75 insertions(+)
 create mode 100644 nixos/modules/config/lix.nix

diff --git a/nixos/modules/config/lix.nix b/nixos/modules/config/lix.nix
new file mode 100644
index 000000000000..1082379aa939
--- /dev/null
+++ b/nixos/modules/config/lix.nix
@@ -0,0 +1,74 @@
+/*
+  This is the Lix variant of the `nix.` option tree.
+
+  This module is in charge of rewiring various programs to
+  reuse Lix directly.
+*/
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) mkEnableOption mkOption mkIf types literalExpression;
+  cfg = config.lix;
+in
+{
+  options.lix = {
+    enable = mkEnableOption "a Lix-based NixOS system";
+
+    packages = mkOption {
+      type = types.raw;
+      default = pkgs.lixPackageSets.stable;
+      defaultText = literalExpression "pkgs.lixPackageSets.stable";
+      example = literalExpression "pkgs.lixPackageSets.latest";
+      description = ''
+        This option specifies the set of Lix packages instance to use throughout the system.
+
+        It must contain the `lix` attribute at least.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    nix.package = cfg.packages.lix;
+
+    nixpkgs.overlays = [
+      (self: scope: {
+        nixpkgs-review = scope.nixpkgs-review.override {
+          nix = cfg.packages.lix;
+        };
+
+        nix-direnv = scope.nix-direnv.override {
+          nix = cfg.packages.lix;
+        };
+
+        nix-fast-build = scope.nix-fast-build.override {
+          inherit (self) nix-eval-jobs;
+        };
+
+        inherit (cfg.packages) nix-eval-jobs;
+
+        nix-serve-ng = lib.pipe (scope.nix-serve-ng.override { nix = cfg.packages.lix; }) [
+          (scope.haskell.lib.compose.enableCabalFlag "lix")
+          (scope.haskell.lib.compose.overrideCabal (drv: {
+            # https://github.com/aristanetworks/nix-serve-ng/issues/46
+            # Resetting (previous) broken flag since it may be related to C++ Nix
+            broken = lib.versionAtLeast self.lix.version "2.93";
+          }))
+        ];
+
+        colmena = scope.colmena.override {
+          nix = cfg.packages.lix;
+          inherit (self) nix-eval-jobs;
+        };
+
+        nix-update = scope.nix-update.override {
+          nix = cfg.packages.lix;
+          inherit (self) nixpkgs-review;
+        };
+      })
+    ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 62a90d843020..36b9bc1dd6db 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -14,6 +14,7 @@
   ./config/iproute2.nix
   ./config/ldap.nix
   ./config/ldso.nix
+  ./config/lix.nix
   ./config/locale.nix
   ./config/malloc.nix
   ./config/mysql.nix
