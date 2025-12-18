From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs_2_4: init at 2.4.0
Date: Thu, 18 Dec 2025 20:05:02 +0000
Message-ID: <472150.patch.884f30dc103c@nixpkgs.nixlore.dev>
In-Reply-To: <472150@nixpkgs.nixlore.dev>
References: <472150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472150/commits/884f30dc103c8434de9319f7a0bd29139db7dde8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update zfs_unstable as well.

Not changing default zfs yet. This is also to make it easier to backport
this PR while keeping the 25.11 default unchanged.

(cherry picked from commit f74c64bacf35f0be2c781de68afc2c84a8c54ea1)
---
 nixos/tests/zfs.nix                     |  5 ++++
 pkgs/os-specific/linux/zfs/2_4.nix      | 34 +++++++++++++++++++++++++
 pkgs/os-specific/linux/zfs/unstable.nix |  4 +--
 pkgs/top-level/all-packages.nix         |  4 +++
 pkgs/top-level/linux-kernels.nix        |  4 +++
 5 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/zfs/2_4.nix

diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 0f0f40e00020..5a7c493e42b1 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -209,6 +209,11 @@ in
     kernelPackages = pkgs.linuxPackages;
   };
 
+  series_2_4 = makeZfsTest {
+    zfsPackage = pkgs.zfs_2_4;
+    kernelPackages = pkgs.linuxPackages;
+  };
+
   unstable = makeZfsTest {
     zfsPackage = pkgs.zfs_unstable;
     kernelPackages = pkgs.linuxPackages;
diff --git a/pkgs/os-specific/linux/zfs/2_4.nix b/pkgs/os-specific/linux/zfs/2_4.nix
new file mode 100644
index 000000000000..9874986076d7
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/2_4.nix
@@ -0,0 +1,34 @@
+{
+  callPackage,
+  lib,
+  nixosTests,
+  stdenv,
+  fetchpatch,
+  ...
+}@args:
+
+callPackage ./generic.nix args {
+  # You have to ensure that in `pkgs/top-level/linux-kernels.nix`
+  # this attribute is the correct one for this package.
+  kernelModuleAttribute = "zfs_2_4";
+
+  kernelMinSupportedMajorMinor = "4.18";
+  kernelMaxSupportedMajorMinor = "6.18";
+
+  # this package should point to the latest release.
+  version = "2.4.0";
+
+  tests = {
+    inherit (nixosTests.zfs) series_2_4;
+  }
+  // lib.optionalAttrs stdenv.isx86_64 {
+    inherit (nixosTests.zfs) installer;
+  };
+
+  maintainers = with lib.maintainers; [
+    adamcstephens
+    amarshall
+  ];
+
+  hash = "sha256-v78Tn1Im9h8Sjd4XACYesPOD+hlUR3Cmg8XjcJXOuwM=";
+}
diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index 119c2ca8ed41..5620143d9a67 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -16,14 +16,14 @@ callPackage ./generic.nix args {
   # IMPORTANT: Always use a tagged release candidate or commits from the
   # zfs-<version>-staging branch, because this is tested by the OpenZFS
   # maintainers.
-  version = "2.4.0-rc5";
+  version = "2.4.0";
   # rev = "";
 
   tests = {
     inherit (nixosTests.zfs) unstable;
   };
 
-  hash = "sha256-HLxqzZjAFnaKqzy1CA3RecTdqpheR2pmFCTqMIcm+wk=";
+  hash = "sha256-v78Tn1Im9h8Sjd4XACYesPOD+hlUR3Cmg8XjcJXOuwM=";
 
   extraLongDescription = ''
     This is "unstable" ZFS, and will usually be a pre-release version of ZFS.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a22b0da0825..24d68176018e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10298,11 +10298,15 @@ with pkgs;
       zfs_2_3 = callPackage ../os-specific/linux/zfs/2_3.nix {
         configFile = "user";
       };
+      zfs_2_4 = callPackage ../os-specific/linux/zfs/2_4.nix {
+        configFile = "user";
+      };
       zfs_unstable = callPackage ../os-specific/linux/zfs/unstable.nix {
         configFile = "user";
       };
     })
     zfs_2_3
+    zfs_2_4
     zfs_unstable
     ;
   zfs = zfs_2_3;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index cdf6e9f9439a..fb3febb3390a 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -668,6 +668,10 @@ in
           configFile = "kernel";
           inherit pkgs kernel;
         };
+        zfs_2_4 = callPackage ../os-specific/linux/zfs/2_4.nix {
+          configFile = "kernel";
+          inherit pkgs kernel;
+        };
         zfs_unstable = callPackage ../os-specific/linux/zfs/unstable.nix {
           configFile = "kernel";
           inherit pkgs kernel;
