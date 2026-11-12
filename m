From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: restore libudev support for 2.4
Date: Thu, 12 Nov 2026 19:17:55 +0000
Message-ID: <587323.patch.1ad85004dc4c@nixpkgs.nixlore.dev>
In-Reply-To: <587323@nixpkgs.nixlore.dev>
References: <587323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587323/commits/1ad85004dc4c148642a01a571d333040243f33a6
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the initialization check fix and handle systems without a running udev daemon before enabling libudev for userspace.

Assisted-by: OpenAI Codex (GPT-6.1 Terra)
---
 pkgs/os-specific/linux/zfs/2_4.nix          |  2 ++
 pkgs/os-specific/linux/zfs/generic.nix      |  9 ++++++++-
 pkgs/os-specific/linux/zfs/udev-patches.nix | 12 ++++++++++++
 pkgs/os-specific/linux/zfs/unstable.nix     |  2 ++
 4 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/zfs/udev-patches.nix

diff --git a/pkgs/os-specific/linux/zfs/2_4.nix b/pkgs/os-specific/linux/zfs/2_4.nix
index b3f4ea1291a5..5de1e02b8fcf 100644
--- a/pkgs/os-specific/linux/zfs/2_4.nix
+++ b/pkgs/os-specific/linux/zfs/2_4.nix
@@ -19,6 +19,8 @@ callPackage ./generic.nix args {
 
   # if adding a patch here, check if it also needs to be applied to zfs_unstable
   extraPatches = [ ];
+  extraUserPatches = callPackage ./udev-patches.nix { };
+  enableLibudev = true;
 
   tests = {
     inherit (nixosTests.zfs) series_2_4;
diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index e2b064493a44..619f2c295770 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -26,6 +26,7 @@ let
       gnugrep,
       gnused,
       systemdMinimal,
+      systemdLibs,
       smartmontools,
       enableMail ? false,
       sysstat,
@@ -51,6 +52,8 @@ let
       kernelModuleAttribute,
       extraLongDescription ? "",
       extraPatches ? [ ],
+      extraUserPatches ? [ ],
+      enableLibudev ? false,
       rev ? "zfs-${version}",
       kernelMinSupportedMajorMinor,
       kernelMaxSupportedMajorMinor,
@@ -104,7 +107,10 @@ let
         inherit rev hash;
       };
 
-      patches = extraPatches ++ optionals buildPyzfs [ ./pyzfs-dlopen-absolute-path.patch ];
+      patches =
+        extraPatches
+        ++ optionals buildUser extraUserPatches
+        ++ optionals buildPyzfs [ ./pyzfs-dlopen-absolute-path.patch ];
 
       postPatch =
         optionalString buildKernel ''
@@ -195,6 +201,7 @@ let
           openssl
           curl
         ]
+        ++ optional (buildUser && enableLibudev) systemdLibs
         ++ optionals (buildUser && enablePython) [ python3Packages.python ]
         ++ optionals buildPyzfs [
           python3Packages.packaging
diff --git a/pkgs/os-specific/linux/zfs/udev-patches.nix b/pkgs/os-specific/linux/zfs/udev-patches.nix
new file mode 100644
index 000000000000..ada6e04a98da
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/udev-patches.nix
@@ -0,0 +1,12 @@
+{ fetchurl }:
+
+[
+  (fetchurl {
+    url = "https://github.com/openzfs/zfs/commit/d72c4549082eea1745ed9ca7c3c4232fe38a8090.patch";
+    hash = "sha256-rZgUAt5GBuQTRAiI3Qt51JzenYhJ0m9778PFh5z3uwM=";
+  })
+  (fetchurl {
+    url = "https://github.com/openzfs/zfs/commit/05676ee21e764f487f46a18e07c0396c1538c89d.patch";
+    hash = "sha256-FH/0EvseC5fL1reMdiDxP2bD6QznGlFvBU9QIa35Z60=";
+  })
+]
diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index d599f75359e7..063aa9409a06 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -21,6 +21,8 @@ callPackage ./generic.nix args {
 
   # if adding a patch here, check if it also needs to be applied to the stable branches
   extraPatches = [ ];
+  extraUserPatches = callPackage ./udev-patches.nix { };
+  enableLibudev = true;
 
   tests = {
     inherit (nixosTests.zfs) unstable;
