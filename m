From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nullfsvfs: 0.22 -> 0.26, rename from nullfs
Date: Sat, 16 May 2026 13:54:13 +0000
Message-ID: <520928.patch.3ac94d096b50@nixpkgs.nixlore.dev>
In-Reply-To: <520928@nixpkgs.nixlore.dev>
References: <520928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520928/commits/3ac94d096b50e30012d4b13f76eb3a6ce2ea4a1c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #503391
Failing Hydra build: https://hydra.nixos.org/build/328802230

Changes:
* https://github.com/abbbi/nullfsvfs/releases/tag/v0.26
* https://github.com/abbbi/nullfsvfs/releases/tag/v0.25
* https://github.com/abbbi/nullfsvfs/releases/tag/v0.24
* https://github.com/abbbi/nullfsvfs/releases/tag/v0.23
---
 pkgs/os-specific/linux/nullfs/default.nix    | 48 --------------------
 pkgs/os-specific/linux/nullfsvfs/default.nix | 48 ++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix             |  3 +-
 3 files changed, 50 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/nullfs/default.nix
 create mode 100644 pkgs/os-specific/linux/nullfsvfs/default.nix

diff --git a/pkgs/os-specific/linux/nullfs/default.nix b/pkgs/os-specific/linux/nullfs/default.nix
deleted file mode 100644
index c289c63f3a88..000000000000
--- a/pkgs/os-specific/linux/nullfs/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  kernel,
-  kernelModuleMakeFlags,
-}:
-stdenv.mkDerivation rec {
-  pname = "nullfs";
-  version = "0.22";
-
-  src = fetchFromGitHub {
-    owner = "abbbi";
-    repo = "nullfsvfs";
-    rev = "v${version}";
-    sha256 = "sha256-UJubWx5QfzLAiYTN1BPaziT3gKsTI0OVCmcuwKX3Gp0=";
-  };
-
-  hardeningDisable = [ "pic" ];
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
-  makeFlags = kernelModuleMakeFlags ++ [
-    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-  ];
-
-  prePatch = ''
-    substituteInPlace "Makefile" \
-      --replace-fail "/lib/modules/\$(shell uname -r)/build" "\$(KSRC)"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/fs/nullfs/"
-    install -p -m 644 nullfs.ko $out/lib/modules/${kernel.modDirVersion}/kernel/fs/nullfs/
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Virtual black hole file system that behaves like /dev/null";
-    homepage = "https://github.com/abbbi/nullfsvfs";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ callumio ];
-  };
-}
diff --git a/pkgs/os-specific/linux/nullfsvfs/default.nix b/pkgs/os-specific/linux/nullfsvfs/default.nix
new file mode 100644
index 000000000000..ee9b4ab0ab0e
--- /dev/null
+++ b/pkgs/os-specific/linux/nullfsvfs/default.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+stdenv.mkDerivation rec {
+  pname = "nullfsvfs";
+  version = "0.26";
+
+  src = fetchFromGitHub {
+    owner = "abbbi";
+    repo = "nullfsvfs";
+    rev = "v${version}";
+    sha256 = "sha256-gEvkl8IKekuiQjY+TVaC72vJ310k2A/kXfR5mxdvPpc=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  prePatch = ''
+    substituteInPlace "Makefile" \
+      --replace-fail "/lib/modules/\$(shell uname -r)/build" "\$(KSRC)"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/fs/nullfsvfs/"
+    install -p -m 644 nullfsvfs.ko $out/lib/modules/${kernel.modDirVersion}/kernel/fs/nullfsvfs/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Virtual black hole file system that behaves like /dev/null";
+    homepage = "https://github.com/abbbi/nullfsvfs";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ callumio ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index fb5e3498c376..fe8ebd43504f 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -621,7 +621,7 @@ in
 
         drbd = callPackage ../os-specific/linux/drbd/driver.nix { };
 
-        nullfs = callPackage ../os-specific/linux/nullfs { };
+        nullfsvfs = callPackage ../os-specific/linux/nullfsvfs { };
 
         msi-ec = callPackage ../os-specific/linux/msi-ec { };
 
@@ -647,6 +647,7 @@ in
         system76-power = lib.warnOnInstantiate "kernelPackages.system76-power is now pkgs.system76-power" pkgs.system76-power; # Added 2024-10-16
         system76-scheduler = lib.warnOnInstantiate "kernelPackages.system76-scheduler is now pkgs.system76-scheduler" pkgs.system76-scheduler; # Added 2024-10-16
         tuxedo-keyboard = self.tuxedo-drivers; # Added 2024-09-28
+        nullfs = self.nullfsvfs; # Added 2026-05-16
         phc-intel = throw "phc-intel drivers are no longer supported by any kernel >=4.17"; # added 2025-07-18
         prl-tools = throw "Parallel Tools no longer provide any kernel module, please use pkgs.prl-tools instead."; # added 2025-10-04
         nvidia_dc_565 = throw "nvidiaPackages.dc_565 has reached end of life, see https://endoflife.date/nvidia"; # added 2026-02-10
