From: "Paul Grandperrin" <paul.grandperrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Fri, 26 Jun 2026 21:31:03 +0000
Message-ID: <535825.patch.6f20c42cefe9@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825/commits/6f20c42cefe9d86124ef3258f0fb726bbfda0f18
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix             |  2 +-
 .../boot/loader/systemd-boot/systemd-boot.nix    |  2 +-
 pkgs/os-specific/linux/kernel/build.nix          | 16 ++++++++++++----
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 9f05ac0ccd2e..6ed34f972cc0 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -67,7 +67,7 @@ in
             kernel = super.kernel.override (originalArgs: {
               inherit randstructSeed;
               kernelPatches = (originalArgs.kernelPatches or [ ]) ++ kernelPatches;
-              features = lib.recursiveUpdate super.kernel.features features;
+              features = lib.recursiveUpdate (super.kernel.features or { }) features;
             });
           }
         );
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 28ba374272f3..6dc5dfe4c15d 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -531,7 +531,7 @@ in
         message = "The XBOOTLDR mount point '${toString cfg.xbootldrMountPoint}' cannot be the same as the ESP mount point '${toString efi.efiSysMountPoint}'";
       }
       {
-        assertion = (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub;
+        assertion = config.boot.kernelPackages.kernel.features.efiBootStub or true;
         message = "This kernel does not support the EFI boot stub";
       }
       {
diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 91340c212afd..bd40fdd01d37 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -80,7 +80,7 @@ lib.makeOverridable (
 
     # Whether to utilize the controversial import-from-derivation feature to parse the config
     allowImportFromDerivation ? false,
-    features ? { },
+    features ? null,
     lib ? lib_,
     stdenv ? stdenv_,
   }:
@@ -529,13 +529,21 @@ lib.makeOverridable (
       inherit
         isZen
         withRust
-        # Forwarded into passthru so features survive kernel.override() call chains
-        # used by the NixOS module system (see boot.kernelPackages apply in kernel.nix).
-        features
         ;
       baseVersion = lib.head (lib.splitString "-rc" version);
       kernelOlder = lib.versionOlder baseVersion;
       kernelAtLeast = lib.versionAtLeast baseVersion;
+      # Only forward features into passthru when explicitly provided and non-empty.
+      # Using null as a sentinel for "not declared" preserves the pre-existing
+      # behaviour for linuxManualConfig kernels that don't declare features:
+      # kernel.features remains a missing attribute, so downstream `or` fallbacks
+      # (e.g. in systemd-boot.nix) continue to fire as before.
+      # An empty set is excluded for the same reason: the NixOS apply function in
+      # kernel.nix always passes at least `{}` via lib.recursiveUpdate, so without
+      # this guard features would leak into passthru on every override() call even
+      # for kernels that never declared any.
+    } // lib.optionalAttrs (features != null && features != { }) {
+      inherit features;
     };
 
     # Some image types need special install targets (e.g. uImage is installed with make uinstall on arm)
