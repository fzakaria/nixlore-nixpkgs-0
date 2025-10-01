From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixpkgs: add `nixpkgs.patches` option
Date: Wed, 01 Oct 2025 14:10:46 +0000
Message-ID: <447744.patch.336685a4f5fd@nixpkgs.nixlore.dev>
In-Reply-To: <447744@nixpkgs.nixlore.dev>
References: <447744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447744/commits/336685a4f5fdae774be9cc3381d8ace4e33df27d
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new `nixpkgs.patches` option that allows users to
declaratively apply patches to the entire Nixpkgs tree through their
NixOS configuration.

This is useful for several scenarios:
- Applying upstream PRs that haven't been merged yet
- Testing local changes to nixpkgs without using overlays
- Working around show-stopping bugs while waiting for fixes to reach
  the stable/unstable channels

The implementation uses `applyPatches` to create a patched derivation
of nixpkgs before importing it. Patches are applied before overlays
and config options are processed.
---
 nixos/modules/misc/nixpkgs.nix | 71 +++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 07845a4ece8e..2cc6c9597b50 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -70,6 +70,19 @@ let
     ++ lib.optional (opt.localSystem.highestPrio < (lib.mkOptionDefault { }).priority) opt.localSystem
     ++ lib.optional (opt.crossSystem.highestPrio < (lib.mkOptionDefault { }).priority) opt.crossSystem;
 
+  nixpkgs =
+    if cfg.patches != [ ] then
+      (import ../../.. {
+        inherit (cfg.buildPlatform) system;
+      }).applyPatches
+        {
+          name = "nixpkgs-patched";
+          src = ../../..;
+          patches = cfg.patches;
+        }
+    else
+      ../../..;
+
   defaultPkgs =
     if opt.hostPlatform.isDefined then
       let
@@ -85,14 +98,14 @@ let
               localSystem = cfg.hostPlatform;
             };
       in
-      import ../../.. (
+      import nixpkgs (
         {
           inherit (cfg) config overlays;
         }
         // systemArgs
       )
     else
-      import ../../.. {
+      import nixpkgs {
         inherit (cfg)
           config
           overlays
@@ -194,6 +207,48 @@ in
       '';
     };
 
+    patches = lib.mkOption {
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          (builtins.fetchurl {
+            url = "https://github.com/NixOS/nixpkgs/pull/12345.patch";
+            sha256 = "0000000000000000000000000000000000000000000000000000000000000000";
+          })
+          ./local-nixpkgs.patch
+        ]
+      '';
+      type = lib.types.listOf lib.types.path;
+      description = ''
+        List of patches to apply to the Nixpkgs source tree.
+
+        This option allows patching the entire Nixpkgs tree, which can be useful
+        for applying upstream PRs that haven't been merged yet, or for testing
+        local changes.
+
+        You can obtain patches from GitHub PRs by using `builtins.fetchurl`:
+
+        ```nix
+        builtins.fetchurl {
+          url = "https://github.com/NixOS/nixpkgs/pull/12345.patch";
+          sha256 = "0000000...";
+        }
+        ```
+
+        Or use local patch files: `./my-fix.patch`
+
+        **Important:** Do NOT use `pkgs.fetchpatch` or any other `pkgs.*` functions
+        here, as it will cause infinite recursion. Use `builtins.fetchurl` instead.
+
+        Note: This option has no effect when {option}`nixpkgs.pkgs` is set.
+        Patches are applied before overlays and config options.
+
+        Warning: Patching Nixpkgs directly can lead to cache misses and increased
+        build times, as many packages may need to be rebuilt. Use this option
+        sparingly and consider using overlays for package-specific changes instead.
+      '';
+    };
+
     hostPlatform = lib.mkOption {
       type = lib.types.either lib.types.str lib.types.attrs; # TODO utilize lib.systems.parsedPlatform
       example = {
@@ -415,6 +470,18 @@ in
             ${lib.concatMapStringsSep "\n" (file: "  - ${file}") opt.config.files}
           '';
         }
+        {
+          assertion = opt.pkgs.isDefined -> cfg.patches == [ ];
+          message = ''
+            Your system configures nixpkgs with an externally created instance.
+            `nixpkgs.patches` has no effect when `nixpkgs.pkgs` is set.
+
+            Patches should be applied when creating the pkgs instance instead.
+
+            Defined in:
+            ${lib.concatMapStringsSep "\n" (file: "  - ${file}") opt.patches.files}
+          '';
+        }
       ];
   };
 
