From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: tests: kernel-generic: Add kernelPackagesExtensions test
Date: Thu, 02 Oct 2025 20:20:07 +0000
Message-ID: <448069.patch.fa533ecbdf1c@nixpkgs.nixlore.dev>
In-Reply-To: <448069@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069/commits/fa533ecbdf1c4f29732cd1d79f6e5599bbceb7df
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extend kernelPackages using kernelPackagesExtensions by adding a simple
"hello world" kernel module. Ensure it is loaded and the "Hello world!"
printk appears in dmesg.
---
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/kernel-generic.nix                | 61 ------------
 nixos/tests/kernel-generic/default.nix        | 98 +++++++++++++++++++
 .../kernel-generic/hello-world-src/Makefile   | 15 +++
 .../kernel-generic/hello-world-src/hello.c    | 18 ++++
 5 files changed, 132 insertions(+), 62 deletions(-)
 delete mode 100644 nixos/tests/kernel-generic.nix
 create mode 100644 nixos/tests/kernel-generic/default.nix
 create mode 100644 nixos/tests/kernel-generic/hello-world-src/Makefile
 create mode 100644 nixos/tests/kernel-generic/hello-world-src/hello.c

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c0d43a9bea5a..ebb0b9f7388f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -777,7 +777,7 @@ in
   keepalived = runTest ./keepalived.nix;
   keepassxc = runTest ./keepassxc.nix;
   kerberos = handleTest ./kerberos/default.nix { };
-  kernel-generic = handleTest ./kernel-generic.nix { };
+  kernel-generic = handleTest ./kernel-generic { };
   kernel-latest-ath-user-regd = runTest ./kernel-latest-ath-user-regd.nix;
   kernel-rust = handleTest ./kernel-rust.nix { };
   keter = runTest ./keter.nix;
diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
deleted file mode 100644
index 7d15e8bdc11a..000000000000
--- a/nixos/tests/kernel-generic.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-}@args:
-
-with pkgs.lib;
-
-let
-  testsForLinuxPackages =
-    linuxPackages:
-    (import ./make-test-python.nix (
-      { pkgs, ... }:
-      {
-        name = "kernel-${linuxPackages.kernel.version}";
-        meta = with pkgs.lib.maintainers; {
-          maintainers = [
-            nequissimus
-            atemu
-            ma27
-          ];
-        };
-
-        nodes.machine =
-          { ... }:
-          {
-            boot.kernelPackages = linuxPackages;
-          };
-
-        testScript = ''
-          assert "Linux" in machine.succeed("uname -s")
-          assert "${linuxPackages.kernel.modDirVersion}" in machine.succeed("uname -a")
-        '';
-      }
-    ) args);
-  kernels = pkgs.linuxKernel.vanillaPackages // {
-    inherit (pkgs.linuxKernel.packages)
-      linux_6_12_hardened
-      linux_rt_5_4
-      linux_rt_5_10
-      linux_rt_5_15
-      linux_rt_6_1
-      linux_rt_6_6
-      linux_libre
-
-      linux_testing
-      ;
-  };
-
-in
-mapAttrs (_: lP: testsForLinuxPackages lP) kernels
-// {
-  passthru = {
-    inherit testsForLinuxPackages;
-
-    # Useful for development testing of all Kernel configs without building full Kernel
-    configfiles = mapAttrs (_: lP: lP.kernel.configfile) kernels;
-
-    testsForKernel = kernel: testsForLinuxPackages (pkgs.linuxPackagesFor kernel);
-  };
-}
diff --git a/nixos/tests/kernel-generic/default.nix b/nixos/tests/kernel-generic/default.nix
new file mode 100644
index 000000000000..a98015b58ac6
--- /dev/null
+++ b/nixos/tests/kernel-generic/default.nix
@@ -0,0 +1,98 @@
+{
+  system ? builtins.currentSystem,
+  config ? { },
+  pkgs ? import ../.. { inherit system config; },
+}@args:
+
+with pkgs.lib;
+
+let
+  patchedPkgs = pkgs.extend (
+    final: prev: {
+      kernelPackagesExtensions = prev.kernelPackagesExtensions ++ [
+        (
+          finalKernelPackages: _:
+          let
+            finalKernel = finalKernelPackages.kernel;
+          in
+          {
+            hello-world = final.stdenv.mkDerivation {
+              name = "hello-module";
+
+              nativeBuildInputs = finalKernel.moduleBuildDependencies;
+              makeFlags = finalKernel.commonMakeFlags ++ [
+                # Variable refers to the local Makefile.
+                "KDIR=${finalKernel.dev}/lib/modules/${finalKernel.modDirVersion}/build"
+                # Variable of the Linux src tree's main Makefile.
+                "INSTALL_MOD_PATH=$(out)"
+              ];
+
+              buildFlags = [ "modules" ];
+              installTargets = [ "modules_install" ];
+
+              src = ./hello-world-src;
+            };
+          }
+        )
+      ];
+    }
+  );
+
+  testsForLinuxPackages =
+    linuxPackages:
+    (import ../make-test-python.nix (
+      { pkgs, ... }:
+      {
+        name = "kernel-${linuxPackages.kernel.version}";
+        meta = with pkgs.lib.maintainers; {
+          maintainers = [
+            nequissimus
+            atemu
+            ma27
+          ];
+        };
+
+        nodes.machine =
+          { config, ... }:
+          {
+            boot.kernelPackages = linuxPackages;
+
+            boot.extraModulePackages = [ config.boot.kernelPackages.hello-world ];
+
+            boot.kernelModules = [ "hello" ];
+          };
+
+        testScript = ''
+          assert "Linux" in machine.succeed("uname -s")
+          assert "${linuxPackages.kernel.modDirVersion}" in machine.succeed("uname -a")
+
+          assert "Hello world!" in machine.succeed("dmesg")
+        '';
+      }
+    ) args);
+  kernels = patchedPkgs.linuxKernel.vanillaPackages // {
+    inherit (patchedPkgs.linuxKernel.packages)
+      linux_6_12_hardened
+      linux_rt_5_4
+      linux_rt_5_10
+      linux_rt_5_15
+      linux_rt_6_1
+      linux_rt_6_6
+      linux_libre
+
+      linux_testing
+      ;
+  };
+
+in
+mapAttrs (_: lP: testsForLinuxPackages lP) kernels
+// {
+  passthru = {
+    inherit testsForLinuxPackages;
+
+    # Useful for development testing of all Kernel configs without building full Kernel
+    configfiles = mapAttrs (_: lP: lP.kernel.configfile) kernels;
+
+    testsForKernel = kernel: testsForLinuxPackages (pkgs.linuxPackagesFor kernel);
+  };
+}
diff --git a/nixos/tests/kernel-generic/hello-world-src/Makefile b/nixos/tests/kernel-generic/hello-world-src/Makefile
new file mode 100644
index 000000000000..e6931ae44d7c
--- /dev/null
+++ b/nixos/tests/kernel-generic/hello-world-src/Makefile
@@ -0,0 +1,15 @@
+ifneq ($(KERNELRELEASE),)
+# kbuild part of makefile
+obj-m := hello.o
+else
+# normal makefile
+KDIR ?= /lib/modules/`uname -r`/build
+
+.PHONY: modules
+modules:
+	$(MAKE) -C $(KDIR) M=$$PWD modules
+
+.PHONY: modules_install
+modules_install:
+	$(MAKE) -C $(KDIR) M=$$PWD modules_install
+endif
diff --git a/nixos/tests/kernel-generic/hello-world-src/hello.c b/nixos/tests/kernel-generic/hello-world-src/hello.c
new file mode 100644
index 000000000000..abdf1c85903a
--- /dev/null
+++ b/nixos/tests/kernel-generic/hello-world-src/hello.c
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: MIT
+#include <linux/module.h>
+#include <linux/printk.h>
+
+static int hello(void)
+{
+	pr_info("Hello world!");
+	return 0;
+}
+module_init(hello);
+
+static void goodbye(void)
+{
+	pr_info("Goodbye");
+}
+module_exit(goodbye);
+
+MODULE_LICENSE("MIT");
