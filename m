From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtw89: remove
Date: Sat, 17 Oct 2026 06:53:32 +0000
Message-ID: <575152.patch.b1ce0ea9d497@nixpkgs.nixlore.dev>
In-Reply-To: <575152@nixpkgs.nixlore.dev>
References: <575152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575152/commits/b1ce0ea9d497853f67083dd534430036dfa22596
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kernels older than 5.16 were removed in 84787c67d016b16c65f984046fc8993bdc039893
---
 pkgs/os-specific/linux/rtw89/default.nix | 49 ------------------------
 pkgs/top-level/linux-kernels.nix         |  3 --
 2 files changed, 52 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/rtw89/default.nix

diff --git a/pkgs/os-specific/linux/rtw89/default.nix b/pkgs/os-specific/linux/rtw89/default.nix
deleted file mode 100644
index bf01f27a15ba..000000000000
--- a/pkgs/os-specific/linux/rtw89/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  kernel,
-  kernelModuleMakeFlags,
-}:
-
-let
-  modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wireless/realtek/rtw89";
-in
-stdenv.mkDerivation {
-  pname = "rtw89";
-  version = "unstable-2022-12-18";
-
-  src = fetchFromGitHub {
-    owner = "lwfinger";
-    repo = "rtw89";
-    rev = "e834edfe8bee6e27e31c2f783817a9c13ff45665";
-    sha256 = "19ApYiEvA0E6qgf5XQc03paZ+ghjZL8JoC3vSYYw3xU=";
-  };
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-  makeFlags = kernelModuleMakeFlags ++ [
-    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-  ];
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p ${modDestDir}
-    find . -name '*.ko' -exec cp --parents {} ${modDestDir} \;
-    find ${modDestDir} -name '*.ko' -exec xz -f {} \;
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Driver for Realtek 8852AE, 8852BE, and 8853CE, 802.11ax devices";
-    homepage = "https://github.com/lwfinger/rtw89";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ tvorog ];
-    platforms = lib.platforms.linux;
-    broken = kernel.kernelOlder "5.7";
-    priority = -1;
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 2cdf5685ff4d..622f1b4caa59 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -425,9 +425,6 @@ in
 
         rtw88 = callPackage ../os-specific/linux/rtw88 { };
 
-        rtw89 =
-          if lib.versionOlder kernel.version "5.16" then callPackage ../os-specific/linux/rtw89 { } else null;
-
         openafs_1_8 = callPackage ../by-name/op/openafs/module.nix { };
         # Current stable release; don't backport release updates!
         openafs = openafs_1_8;
