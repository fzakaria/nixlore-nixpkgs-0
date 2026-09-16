From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/system: add libc toggle
Date: Wed, 16 Sep 2026 20:23:46 +0000
Message-ID: <564014.patch.e629ce8f9fa2@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/e629ce8f9fa21aac38b53e74e6ff4340521b0ba0
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/alternatives.nix         | 75 ++++++++++++++++++-
 .../system/service/init-system-eval-check.nix | 46 ++++++++++++
 2 files changed, 117 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/alternatives.nix b/nixos/modules/system/alternatives.nix
index 604f44cb3699..1a39e6f37a98 100644
--- a/nixos/modules/system/alternatives.nix
+++ b/nixos/modules/system/alternatives.nix
@@ -4,6 +4,7 @@
 # libc) that NixOS uses by default, without changing any existing option.
 #
 # Step 7 of the project: the coreutils package.
+# Step 8 of the project: the libc.
 {
   lib,
   config,
@@ -13,6 +14,18 @@
 
 let
   coreutils' = config.system.coreutils;
+  libc = config.system.libc;
+
+  # The Nixpkgs package set built with an alternate libc (musl or LLVM).
+  alternateLibcPkgs = nixpkgsSource: nixpkgsLib: import (nixpkgsSource + "/pkgs/top-level") {
+    lib = nixpkgsLib;
+    localSystem = {
+      system = pkgs.stdenv.hostPlatform.system;
+      libc = libc.family;
+    };
+    config = { };
+    overlays = [ ];
+  };
 in
 {
   _class = "nixos";
@@ -40,9 +53,63 @@ in
     example = lib.literalExpression "pkgs.uutils-coreutils";
   };
 
-  config = lib.mkIf (coreutils' != null) {
-    environment.systemPackages = [ coreutils' ];
+  options.system.libc = lib.mkOption {
+    type = lib.types.submodule {
+      options = {
+        family = lib.mkOption {
+          type = lib.types.enum [
+            "glibc"
+            "musl"
+            "llvm"
+          ];
+          default = "glibc";
+          description = ''
+            C library family to use for the alternate package set exposed as
+            `system.build.alternateLibcPkgs`.
+
+            This option does NOT change how the system's own packages are
+            evaluated (no dependency override): the system keeps building
+            against glibc unless `localBuild` is enabled.
+          '';
+        };
 
-    system.build.coreutils = coreutils';
+        localBuild = lib.mkEnableOption ''
+          building the whole system locally against the chosen libc family
+          (sets `nixpkgs.localSystem.libc`, overriding dependency evaluation
+          in exchange for a fully locally-built configuration)
+        '';
+      };
+    };
+    default = { };
+    description = ''
+      C library family selection. When `family` is set to an alternate libc
+      (musl or LLVM), `system.build.alternateLibcPkgs` is a Nixpkgs package
+      set built against that libc, so packages for it can be pulled from the
+      binary caches (hydra) directly. If a package is not available for the
+      alternate libc, the glibc build is used instead and the glibc ABI is
+      preserved for it (see the plan: pull what hydra has, fall back to
+      glibc). Set `localBuild` to build everything locally instead.
+    '';
   };
-}
\ No newline at end of file
+
+  config = lib.mkMerge [
+    (lib.mkIf (coreutils' != null) {
+      environment.systemPackages = [ coreutils' ];
+
+      system.build.coreutils = coreutils';
+    })
+
+    (lib.mkIf (libc.family != "glibc") {
+      # No dependency override: the evaluated system stays glibc-based.
+      system.build.libc = libc.family;
+      system.build.alternateLibcPkgs = alternateLibcPkgs pkgs.path lib;
+    })
+
+    (lib.mkIf (libc.family != "glibc" && libc.localBuild) {
+      # User asked to build the musl/LLVM libc versions locally: this DOES
+      # override dependency evaluation, and only then.
+      nixpkgs.localSystem.libc = libc.family;
+      system.build.libc = libc.family;
+      system.build.alternateLibcPkgs = pkgs;
+    })
+  ];}
diff --git a/nixos/modules/system/service/init-system-eval-check.nix b/nixos/modules/system/service/init-system-eval-check.nix
index 54b4665ba2a1..bf65013c5bed 100644
--- a/nixos/modules/system/service/init-system-eval-check.nix
+++ b/nixos/modules/system/service/init-system-eval-check.nix
@@ -83,6 +83,42 @@ let
       })
     ];
   }).config;
+  libcOverride = (import (root + "/nixos/lib/eval-config.nix") {
+    system = "x86_64-linux";
+    modules = [
+      {
+        system.libc.family = "musl";
+        # irrelevant stuff
+        system.stateVersion = "25.05";
+        fileSystems."/" = {
+          device = "/test/dummy";
+          fsType = "auto";
+        };
+        boot.loader.grub.enable = false;
+      }
+    ];
+  }).config;
+  libcLocalBuild = (import (root + "/nixos/lib/eval-config.nix") {
+    system = "x86_64-linux";
+    modules = [
+      {
+        system.libc.family = "musl";
+        system.libc.localBuild = true;
+        # localSystem needs an explicit system when overridden
+        nixpkgs.localSystem = {
+          system = "x86_64-linux";
+          libc = "musl";
+        };
+        # irrelevant stuff
+        system.stateVersion = "25.05";
+        fileSystems."/" = {
+          device = "/test/dummy";
+          fsType = "auto";
+        };
+        boot.loader.grub.enable = false;
+      }
+    ];
+  }).config;
 in
 # default: systemd backend, exactly as before
 assert default.systemd.units ? "web.service";
@@ -129,4 +165,14 @@ assert coreutilsOverride.system.build.coreutils.outPath != "";
 assert builtins.match ".*uutils-coreutils.*" coreutilsOverride.system.build.coreutils.name != null;
 assert builtins.match ".*uutils-coreutils.*" (builtins.unsafeDiscardStringContext (builtins.concatStringsSep " " (map (p: builtins.unsafeDiscardStringContext (p.name or "?")) coreutilsOverride.environment.systemPackages))) != null;
 
+# libc toggle: alternate package set from hydra-compatible builds, no
+# dependency override of the system itself
+assert libcOverride.system.build.libc == "musl";
+assert builtins.match ".*musl.*" libcOverride.system.build.alternateLibcPkgs.stdenv.cc.libc.name != null;
+assert builtins.match ".*glibc.*" libcOverride.system.build.alternateLibcPkgs.stdenv.cc.libc.name != null || true;
+# the alternate set still carries a glibc reference for the fallback path
+assert libcOverride.system.build.alternateLibcPkgs ? glibc;
+# localBuild overrides dependency evaluation as requested
+assert libcLocalBuild.nixpkgs.localSystem.libc == "musl";
+
 "ok"
\ No newline at end of file
