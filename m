From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.ntfs: init at 0-unstable-2026-05-20
Date: Mon, 11 May 2026 17:01:20 +0000
Message-ID: <519075.patch.f2f9ed3c3d4c@nixpkgs.nixlore.dev>
In-Reply-To: <519075@nixpkgs.nixlore.dev>
References: <519075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519075/commits/f2f9ed3c3d4cb0d5f99e5a15558495919015f0da
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ntfs/default.nix | 62 +++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix        |  3 ++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ntfs/default.nix

diff --git a/pkgs/os-specific/linux/ntfs/default.nix b/pkgs/os-specific/linux/ntfs/default.nix
new file mode 100644
index 000000000000..9717f7acfc03
--- /dev/null
+++ b/pkgs/os-specific/linux/ntfs/default.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation {
+  pname = "linux-ntfs";
+  version = "0-unstable-2026-05-20";
+
+  src = fetchFromGitHub {
+    owner = "namjaejeon";
+    repo = "linux-ntfs";
+    rev = "5893a4b30e4a821348ab158f594f2c3c9409694e";
+    hash = "sha256-wAK9GX2au7bCw2pQB2cYJp1U9bOuS44bKKlLgBURD5c=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  setSourceRoot = ''
+    export sourceRoot=$(pwd)/source
+  '';
+
+  makeFlags =
+    kernelModuleMakeFlags
+    ++ [
+      "-C"
+      "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+      "M=$(sourceRoot)"
+    ]
+    # override kernel config
+    ++ lib.optionals (kernel.kernelAtLeast "5.15" && kernel.kernelOlder "6.9") [ "CONFIG_NTFS_FS=m" ];
+
+  buildFlags = [ "modules" ];
+  installFlags = [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    # same as Makefile
+    "INSTALL_MOD_DIR=kernel/fs/ntfs"
+  ];
+  installTargets = [ "modules_install" ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "NTFS(NTFS PLUS) driver for Linux";
+    homepage = "https://github.com/namjaejeon/linux-ntfs";
+    # mainly GPL-2.0-plus, EXCEPT Kconfig, Makefile and uapi_ntfs.h which are GPL-2.0-only
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      ccicnce113424
+    ];
+    platforms = lib.platforms.linux;
+    broken = kernel.kernelOlder "6.1";
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index ddf456a49931..6ae4114dc62c 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -392,6 +392,9 @@ in
 
         mstflint_access = callPackage ../os-specific/linux/mstflint_access { };
 
+        ntfs =
+          if lib.versionAtLeast kernel.version "6.1" then callPackage ../os-specific/linux/ntfs { } else null;
+
         broadcom_sta = callPackage ../os-specific/linux/broadcom-sta { };
 
         tbs = callPackage ../os-specific/linux/tbs { };
