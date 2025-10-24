From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos: introduce system.rebuild.enableNom option
Date: Fri, 24 Oct 2025 22:23:55 +0000
Message-ID: <455383.patch.d0e571d973c8@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/d0e571d973c8e39d4ca0a465796c8a7c0efe3b84
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses `nix-output-monitor` to produce a much better looking `nixos-rebuild` experience.
---
 nixos/modules/installer/tools/tools.nix      |  9 +++++++++
 nixos/tests/all-tests.nix                    |  1 +
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix |  6 ++++++
 pkgs/by-name/ni/nixos-rebuild-ng/python.nix  | 20 ++++++++++++++++++--
 4 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index bf8a27419ae2..5e5c3bc3ea2c 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -72,6 +72,7 @@ let
   nixos-rebuild-ng = pkgs.nixos-rebuild-ng.override {
     nix = config.nix.package;
     withNgSuffix = false;
+    withNom = config.system.rebuild.enableNom;
     withReexec = true;
   };
 
@@ -287,6 +288,14 @@ in
     '';
   };
 
+  options.system.rebuild.enableNom = lib.mkEnableOption "" // {
+    default = false;
+    description = ''
+      Whether to use ‘nix-output-monitor’ in place of ‘nix’ when rebuilding.
+      This produces a more aesthetically pleasing terminal experience.
+    '';
+  };
+
   imports =
     let
       mkToolModule =
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3af4002a6aa2..7f8fb7f1c2b7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1059,6 +1059,7 @@ in
   nixos-rebuild-specialisations-ng = runTestOn [ "x86_64-linux" ] {
     imports = [ ./nixos-rebuild-specialisations.nix ];
     _module.args.withNg = true;
+    _module.args.withNom = true;
   };
   nixos-rebuild-target-host = runTest {
     imports = [ ./nixos-rebuild-target-host.nix ];
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 8add24cc58cb..8db38e732649 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -1,5 +1,7 @@
 {
+  lib,
   stdenv,
+  makeBinaryWrapper,
   python3Packages,
 
   # These are required to be passed through.
@@ -7,12 +9,14 @@
   lixPackageSets,
   mkShell,
   nix,
+  nix-output-monitor,
   nixVersions,
   nixos-rebuild-ng,
   nixosTests,
   scdoc,
 
   withNgSuffix ? true,
+  withNom ? false,
   withReexec ? false,
   withShellFiles ? true,
   # Very long tmp dirs lead to "too long for Unix domain socket"
@@ -26,11 +30,13 @@ python3Packages.callPackage ./python.nix {
     lixPackageSets
     mkShell
     nix
+    nix-output-monitor
     nixVersions
     nixos-rebuild-ng
     nixosTests
     scdoc
     withNgSuffix
+    withNom
     withReexec
     withShellFiles
     withTmpdir
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
index 9f30205e76d2..152a0b510526 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
@@ -13,6 +13,7 @@
   lixPackageSets,
   mkShell,
   nix,
+  nix-output-monitor,
   nixVersions,
   nixos-rebuild-ng,
   nixosTests,
@@ -21,6 +22,7 @@
 
   # Override interface, required to be passed in from `./package.nix`.
   withNgSuffix,
+  withNom,
   withReexec,
   withShellFiles,
   withTmpdir,
@@ -28,6 +30,15 @@
 let
   executable = if withNgSuffix then "nixos-rebuild-ng" else "nixos-rebuild";
   version = lib.trivial.release;
+
+  # If we're using `nix-output-monitor`, make sure it's pinned to the right version of Nix.
+  nix-output-monitor-pinned = nix-output-monitor.override {
+    withPinnedNix = true;
+    inherit nix;
+  };
+
+  maybeNom = if withNom then nix-output-monitor-pinned else nix;
+  nix-or-nom = if withNom then "nom" else "nix";
 in
 buildPythonApplication {
   pname = "nixos-rebuild-ng";
@@ -50,14 +61,15 @@ buildPythonApplication {
       inherit executable version;
 
       # Make sure that we use the Nix package we depend on, not the ambient Nix in the PATH.
+      # If we've requested to use `nom`, use that for `nix` and `nix-build` commands.
       #
       # This is important, because NixOS defaults the architecture of the rebuilt system to the
       # architecture of the nix-* binaries used. So if on an amd64 system the user has an i686 Nix
       # package in her PATH, then we would silently downgrade the whole system to be i686 NixOS on
       # the next reboot.
       nix = lib.getExe' nix "nix";
-      nix-or-nom = lib.getExe' nix "nix";
-      nix-build = lib.getExe' nix "nix-build";
+      nix-or-nom = lib.getExe' maybeNom "${nix-or-nom}";
+      nix-build = lib.getExe' maybeNom "${nix-or-nom}-build";
       nix-channel = lib.getExe' nix "nix-channel";
       nix-copy-closure = lib.getExe' nix "nix-copy-closure";
       nix-env = lib.getExe' nix "nix-env";
@@ -106,6 +118,10 @@ buildPythonApplication {
       };
 
       tests = {
+        with_nom = nixos-rebuild-ng.override {
+          withNom = true;
+        };
+
         with_reexec = nixos-rebuild-ng.override {
           withReexec = true;
           withNgSuffix = false;
