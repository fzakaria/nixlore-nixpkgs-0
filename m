From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linuxPackages.nvidia_x11.open: Format file
Date: Thu, 29 Jan 2026 01:29:36 +0000
Message-ID: <484933.patch.4cf099174b26@nixpkgs.nixlore.dev>
In-Reply-To: <484933@nixpkgs.nixlore.dev>
References: <484933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484933/commits/4cf099174b260fe73d02b16f456e2bd14334f293
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done separately from 857adb6674b6f18b6719976d2a700819fa3389d1 so the
actual change is not hidden through this huge reformat.
---
 pkgs/os-specific/linux/nvidia-x11/open.nix | 84 +++++++++++-----------
 1 file changed, 41 insertions(+), 43 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
index fe4d1acb44e2..5a897e0dd138 100644
--- a/pkgs/os-specific/linux/nvidia-x11/open.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/open.nix
@@ -10,52 +10,50 @@
   broken ? false,
 }:
 
-stdenv.mkDerivation (
-  {
-    pname = "nvidia-open";
-    version = "${kernel.version}-${nvidia_x11.version}";
+stdenv.mkDerivation {
+  pname = "nvidia-open";
+  version = "${kernel.version}-${nvidia_x11.version}";
 
-    src = fetchFromGitHub {
-      owner = "NVIDIA";
-      repo = "open-gpu-kernel-modules";
-      rev = nvidia_x11.version;
-      inherit hash;
-    };
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "open-gpu-kernel-modules";
+    rev = nvidia_x11.version;
+    inherit hash;
+  };
 
-    inherit patches;
+  inherit patches;
 
-    nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies;
 
-    makeFlags =
-      kernelModuleMakeFlags
-      ++ [
-        "IGNORE_PREEMPT_RT_PRESENCE=1"
-        "SYSSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
-        "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-        "MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
-        "DATE="
-        "TARGET_ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
-      ]
-      ++ lib.optionals stdenv.cc.isClang [
-        "C_INCLUDE_PATH=${lib.getLib stdenv.cc.cc}/lib/clang/${lib.versions.major stdenv.cc.cc.version}/include"
-      ];
+  makeFlags =
+    kernelModuleMakeFlags
+    ++ [
+      "IGNORE_PREEMPT_RT_PRESENCE=1"
+      "SYSSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
+      "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+      "MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
+      "DATE="
+      "TARGET_ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
+    ]
+    ++ lib.optionals stdenv.cc.isClang [
+      "C_INCLUDE_PATH=${lib.getLib stdenv.cc.cc}/lib/clang/${lib.versions.major stdenv.cc.cc.version}/include"
+    ];
 
-    installTargets = [ "modules_install" ];
-    enableParallelBuilding = true;
+  installTargets = [ "modules_install" ];
+  enableParallelBuilding = true;
 
-    meta = {
-      description = "NVIDIA Linux Open GPU Kernel Module";
-      homepage = "https://github.com/NVIDIA/open-gpu-kernel-modules";
-      license = with lib.licenses; [
-        gpl2Plus
-        mit
-      ];
-      platforms = [
-        "x86_64-linux"
-        "aarch64-linux"
-      ];
-      maintainers = with lib.maintainers; [ nickcao ];
-      inherit broken;
-    };
-  }
-)
+  meta = {
+    description = "NVIDIA Linux Open GPU Kernel Module";
+    homepage = "https://github.com/NVIDIA/open-gpu-kernel-modules";
+    license = with lib.licenses; [
+      gpl2Plus
+      mit
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [ nickcao ];
+    inherit broken;
+  };
+}
