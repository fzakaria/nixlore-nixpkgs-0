From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: low-hanging fruits / cleanups
Date: Sat, 01 Nov 2025 16:24:03 +0000
Message-ID: <448835.c3476536100@nixpkgs.nixlore.dev>
In-Reply-To: <448835@nixpkgs.nixlore.dev>
References: <448835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448835#issuecomment-3476536100
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR, or more exactly 845e340ed98ef6d8a5c5d7069663f2cd034e508a, breaks conditionally applying kernel patches according to the chosen kernel package's version in a NixOS configuration.

Reproducer:
```nix
# Minimal reproducer for a NixOS regression.
#
# Assuming this file is named `nixos-config.nix` and put at the root of a Nixpkgs checkout.
#
# ```
# NIX_PATH= nix-instantiate ./nixos --arg configuration ./nixos-config.nix
# ```

{ config, lib, pkgs, ... }:

let
  conditionallyApplyPatches =
    kernel:
    # What this does doesn't matter for the regression.
    # Accessing `version` is what matters.
    if lib.versionAtLeast kernel.version "69.420" then
      []
    else
      []
  ;
in
{
  boot.kernelPatches =
    (conditionallyApplyPatches config.boot.kernelPackages.kernel)
  ;

  # Ignore the following, only used to make `topLevel` eval without assertions.
  fileSystems = { "/" = { device = "nodev"; }; };
  boot.loader.grub.device = "/dev/null";
}
```
Sample log on 2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15:
```
 $ NIX_PATH= nix-instantiate ./nixos --arg configuration ./nixos-config.nix 
trace: evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
error:
       … while calling the 'head' builtin
         at .../nixpkgs/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at .../nixpkgs/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered
       at .../nixpkgs/nixos/modules/system/boot/kernel.nix:67:13:
           66|           self: super: {
           67|             kernel = super.kernel.override (originalArgs: {
             |             ^
           68|               inherit randstructSeed;

```
Reverting the commit with the following makes the evaluation work again:

the diff
```diff
commit bbbdd267b752064a1da36d9cea69f5725b91694d
Author: Samuel Dionne-Riel <samuel@dionne-riel.com>
Date:   Sat Nov 1 11:58:24 2025 -0400

    Revert "linux: drop hacky passing around of positions"
    
    This reverts commit 845e340ed98ef6d8a5c5d7069663f2cd034e508a.

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index da50861fb459..4ec0c63cb761 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -51,6 +51,8 @@ lib.makeOverridable (
     version,
     # The kernel pname (should be set for variants)
     pname ? "linux",
+    # Position of the Linux build expression
+    pos ? null,
     # Additional kernel make flags
     extraMakeFlags ? [ ],
     # The name of the kernel module directory
@@ -551,6 +553,8 @@ lib.makeOverridable (
 
     karch = stdenv.hostPlatform.linuxArch;
 
+    pos = lib.optionalDrvAttr (pos != null) pos;
+
     meta = {
       # https://github.com/NixOS/nixpkgs/pull/345534#issuecomment-2391238381
       broken = withRust && lib.versionOlder version "6.12";
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 8eecd334df70..3b50c5fb703e 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -24,8 +24,6 @@ let
   overridableKernel = lib.makeOverridable (
     # The kernel source tarball.
     {
-      pname ? "linux",
-
       src,
 
       # The kernel version.
@@ -98,6 +96,25 @@ let
     # files.
 
     let
+      # Dirty hack to make sure that `version` & `src` have
+      # `<nixpkgs/pkgs/os-specific/linux/kernel/linux-x.y.nix>` as position
+      # when using `builtins.unsafeGetAttrPos`.
+      #
+      # This is to make sure that ofborg actually detects changes in the kernel derivation
+      # and pings all maintainers.
+      #
+      # For further context, see https://github.com/NixOS/nixpkgs/pull/143113#issuecomment-953319957
+      basicArgs = removeAttrs args (
+        lib.filter (
+          x:
+          !(builtins.elem x [
+            "version"
+            "pname"
+            "src"
+          ])
+        ) (lib.attrNames args)
+      );
+
       # Combine the `features' attribute sets of all the kernel patches.
       kernelFeatures = lib.foldr (x: y: (x.features or { }) // y) (
         {
@@ -281,11 +298,10 @@ let
         };
       }; # end of configfile derivation
 
-      kernel = (callPackage ./build.nix { inherit lib stdenv buildPackages; }) {
+      kernel = (callPackage ./build.nix { inherit lib stdenv buildPackages; }) (
+      basicArgs
+      // {
         inherit
-          pname
-          version
-          src
           kernelPatches
           randstructSeed
           extraMakeFlags
@@ -293,13 +309,15 @@ let
           configfile
           modDirVersion
           ;
+        pos = builtins.unsafeGetAttrPos "version" args;
 
         config = {
           CONFIG_MODULES = "y";
           CONFIG_FW_LOADER = "y";
           CONFIG_RUST = if withRust then "y" else "n";
         };
-      };
+      }
+    );
 
     in
     kernel.overrideAttrs (
@@ -308,6 +326,7 @@ let
         passthru =
           previousAttrs.passthru or { }
           // extraPassthru
+          // basicArgs
           // {
             features = kernelFeatures;
             inherit

```
