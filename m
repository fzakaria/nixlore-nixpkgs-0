From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: modules-closure: allowMissing can be an array of module names
Date: Fri, 07 Nov 2025 22:33:10 +0000
Message-ID: <459594.patch.d4e9e6e278f7@nixpkgs.nixlore.dev>
In-Reply-To: <459594@nixpkgs.nixlore.dev>
References: <459594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459594/commits/d4e9e6e278f76e13fd3d401f4f847a525b6b566c
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am building a minified kernel for an arm64 machine without autoModules
= true and which has LUKS enabled. LUKS would like to make cryptd
available to loaded in the initrd and does so by adding it to
boot.initrd.availableKernelModules. The default configuration for arm64
does not enable CONFIG_CRYPTD and the module is not built.
makeModuleClosure does not allow modules to be missing by default, thus
the shrunk modules closure fails to build. I can set
boot.initrd.allowMissingModules = true, but I'd still like to
audit/understand which modules are missing and either bless them to be
missing or ensure the module is built. Update "allowMissing" to be
either a bool or (new) a list of modules which can be missing.
---
 nixos/modules/system/boot/kernel.nix         |  5 ++++-
 pkgs/build-support/kernel/modules-closure.sh | 18 ++++++++++++++----
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 9a3138ff37eb..d4ac08ec1a5a 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -265,7 +265,10 @@ in
     };
 
     boot.initrd.allowMissingModules = mkOption {
-      type = types.bool;
+      type = types.oneOf [
+        types.bool
+        (types.listOf types.str)
+      ];
       default = false;
       description = ''
         Whether the initrd can be built even though modules listed in
diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 45423d21a570..0b4aee5c48f9 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -12,6 +12,15 @@ if ! test -d "$kernel/lib/modules"; then
     fi
 fi
 
+allowedMissing() {
+  local module="$1"
+
+  # Check if allowMissing is not set, or if the current module is not in the allowMissing list
+  if test -z "$allowMissing" || { test "$allowMissing" != "1" && ! echo "$allowMissing" | grep -qw "$module"; }; then
+    exit 1
+  fi
+}
+
 version=$(cd $kernel/lib/modules && ls -d *)
 
 echo "kernel version is $version"
@@ -30,7 +39,7 @@ for module in $rootModules; do
                 echo "  builtin dependency: $module";;
             insmod)
                 touch found
-                if ! test -e "$module"; then
+                if ! test -e "$module" && ! allowedMissing "$module"; then
                     echo "  dependency not found: $module"
                     exit 1
                 fi
@@ -53,11 +62,12 @@ for module in $rootModules; do
                 echo "  unexpected modprobe output: $cmd $module"
                 exit 1;;
         esac
-    done || test -n "$allowMissing"
+    done || allowedMissing "$module"
     if ! test -e found; then
         echo "  not found"
-        if test -z "$allowMissing"; then
-            exit 1
+
+        if ! allowedMissing "$module"; then
+          exit 1
         fi
     else
         rm found
