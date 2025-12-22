From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdb: rename misnamed hostCpuOnly to targetCpuOnly
Date: Mon, 22 Dec 2025 15:30:03 +0000
Message-ID: <473325.patch.25f27daf86a4@nixpkgs.nixlore.dev>
In-Reply-To: <473325@nixpkgs.nixlore.dev>
References: <473325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473325/commits/25f27daf86a47b9d6cfbda3326d0c13fa71044b1
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiled GDB with hostCpuOnly set to true can debug the target
architecture, not the host architecture. For example, on my machine,
pkgsCross.arm-embedded.buildPackages.gdbHostCpuOnly is compiled with
--host=x86_64-unknown-linux-gnu --target=arm-none-eabi, and is meant to
debug ARM, even if its name would make you think it's for x86-64.
---
 pkgs/by-name/gd/gdb/package.nix     | 10 ++++------
 pkgs/kde/plasma/drkonqi/default.nix |  2 +-
 pkgs/top-level/aliases.nix          |  1 +
 pkgs/top-level/all-packages.nix     |  2 +-
 4 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 331de2cd6431..778d086bf712 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -35,7 +35,7 @@
   python3,
   enableDebuginfod ? lib.meta.availableOn stdenv.hostPlatform elfutils,
   elfutils,
-  hostCpuOnly ? false,
+  targetCpuOnly ? false,
   enableSim ? false,
   enableUbsan ? false,
   safePaths ? [
@@ -60,7 +60,7 @@ let
   targetPrefix = optionalString (
     stdenv.targetPlatform != stdenv.hostPlatform
   ) "${stdenv.targetPlatform.config}-";
-  pname = targetPrefix + "gdb" + optionalString hostCpuOnly "-host-cpu-only";
+  pname = targetPrefix + "gdb" + optionalString targetCpuOnly "-target-cpu-only";
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -87,9 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./debug-info-from-env.patch
   ]
-  ++ optionals stdenv.hostPlatform.isDarwin [
-    ./darwin-target-match.patch
-  ];
+  ++ optionals stdenv.hostPlatform.isDarwin [ ./darwin-target-match.patch ];
 
   nativeBuildInputs = [
     pkg-config
@@ -185,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
       !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isLoongArch64
     ) "inprocess-agent")
   ]
-  ++ optional (!hostCpuOnly) "--enable-targets=all"
+  ++ optional (!targetCpuOnly) "--enable-targets=all"
   # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
   ++ optional (
     stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
diff --git a/pkgs/kde/plasma/drkonqi/default.nix b/pkgs/kde/plasma/drkonqi/default.nix
index 9ae29a108057..773e5d23ffbf 100644
--- a/pkgs/kde/plasma/drkonqi/default.nix
+++ b/pkgs/kde/plasma/drkonqi/default.nix
@@ -9,7 +9,7 @@
 }:
 let
   gdb' = gdb.override {
-    hostCpuOnly = true;
+    targetCpuOnly = true;
     python3 = python3.withPackages (ps: [
       ps.psutil
       ps.pygdbmi
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c4a2c5e9bdc5..5407a8bde083 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -798,6 +798,7 @@ mapAliases {
   gcc12 = throw "gcc12 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gcc12Stdenv = throw "gcc12Stdenv has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gccgo12 = throw "gccgo12 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
+  gdbHostCpuOnly = warnAlias "'gdbHostCpuOnly' has been renamed to/replaced by 'gdbTargetCpuOnly'" gdbTargetCpuOnly; # Added 2026-04-04
   gdc11 = throw "gdc11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gdc = throw "gdc has been removed from Nixpkgs, as recent versions require complex bootstrapping"; # Added 2025-08-08
   gdmd = throw "gdmd has been removed from Nixpkgs, as it depends on GDC which was removed"; # Added 2025-08-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b74acf1f8d7..e17306bc940d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6103,7 +6103,7 @@ with pkgs;
     enablePythonApi = false;
   };
 
-  gdbHostCpuOnly = gdb.override { hostCpuOnly = true; };
+  gdbTargetCpuOnly = gdb.override { targetCpuOnly = true; };
 
   valgrind-light = (valgrind.override { gdb = null; }).overrideAttrs (oldAttrs: {
     meta = oldAttrs.meta // {
