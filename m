From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.intel-speed-select: remove
Date: Sat, 17 Oct 2026 07:00:28 +0000
Message-ID: <575153.patch.c86026eb18dd@nixpkgs.nixlore.dev>
In-Reply-To: <575153@nixpkgs.nixlore.dev>
References: <575153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575153/commits/c86026eb18ddcb3fe9f1bc619ffbecba7330f6d7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

supported kernels were removed in 84787c67d016b16c65f984046fc8993bdc039893
---
 .../linux/intel-speed-select/default.nix      | 29 -------------------
 pkgs/top-level/linux-kernels.nix              |  6 ----
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/intel-speed-select/default.nix

diff --git a/pkgs/os-specific/linux/intel-speed-select/default.nix b/pkgs/os-specific/linux/intel-speed-select/default.nix
deleted file mode 100644
index 1ea8119c7990..000000000000
--- a/pkgs/os-specific/linux/intel-speed-select/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  stdenv,
-  kernel,
-}:
-
-stdenv.mkDerivation {
-  pname = "intel-speed-select";
-  inherit (kernel) src version;
-
-  makeFlags = [ "bindir=${placeholder "out"}/bin" ];
-
-  postPatch = ''
-    cd tools/power/x86/intel-speed-select
-    sed -i 's,/usr,,g' Makefile
-  '';
-
-  meta = {
-    description = "Tool to enumerate and control the Intel Speed Select Technology features";
-    mainProgram = "intel-speed-select";
-    homepage = "https://www.kernel.org/";
-    license = lib.licenses.gpl2Only;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ]; # x86-specific
-    broken = kernel.kernelAtLeast "5.18";
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 2cdf5685ff4d..6bee619054d3 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -314,12 +314,6 @@ in
           else
             null;
 
-        intel-speed-select =
-          if lib.versionAtLeast kernel.version "5.3" then
-            callPackage ../os-specific/linux/intel-speed-select { }
-          else
-            null;
-
         ipu6-drivers = callPackage ../os-specific/linux/ipu6-drivers { };
 
         ipu7-drivers = callPackage ../os-specific/linux/ipu7-drivers { };
