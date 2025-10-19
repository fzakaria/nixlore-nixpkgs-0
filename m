From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: tests: kernelGeneric: Fix testsForKernel when accessed outside nixosTests
Date: Sun, 19 Oct 2025 23:54:17 +0000
Message-ID: <453651.patch.147f928da354@nixpkgs.nixlore.dev>
In-Reply-To: <453651@nixpkgs.nixlore.dev>
References: <453651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453651/commits/147f928da354207de65909b248fc7ff08d9722f6
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use patchedPkgs.linuxPackagesFor to ensure the hello-world extension is
applied to a kernel passed from, for example,
linuxKernel.kernels.linux_6_12.tests.testsForKernel

Also add a comment about why we can't use nixpkgs.overlays in this
particular test.

Fixes: fa533ecbdf1c ("nixos: tests: kernel-generic: Add kernelPackagesExtensions test")
---
 nixos/tests/kernel-generic/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/kernel-generic/default.nix b/nixos/tests/kernel-generic/default.nix
index a98015b58ac6..0fd9672d4006 100644
--- a/nixos/tests/kernel-generic/default.nix
+++ b/nixos/tests/kernel-generic/default.nix
@@ -55,6 +55,14 @@ let
         nodes.machine =
           { config, ... }:
           {
+            # we could/would do something like below, but linuxPackages comes from outside
+            # the machine closure, so an overlay doesn't apply to the kernelPackages.
+            # nixpkgs.overlays = [
+            #   (final: prev: {
+            #     kernelPackagesExtensions = prev.kernelPackagesExtensions ++ [ helloWorldExtension ];
+            #   })
+            # ]
+
             boot.kernelPackages = linuxPackages;
 
             boot.extraModulePackages = [ config.boot.kernelPackages.hello-world ];
@@ -93,6 +101,6 @@ mapAttrs (_: lP: testsForLinuxPackages lP) kernels
     # Useful for development testing of all Kernel configs without building full Kernel
     configfiles = mapAttrs (_: lP: lP.kernel.configfile) kernels;
 
-    testsForKernel = kernel: testsForLinuxPackages (pkgs.linuxPackagesFor kernel);
+    testsForKernel = kernel: testsForLinuxPackages (patchedPkgs.linuxPackagesFor kernel);
   };
 }
