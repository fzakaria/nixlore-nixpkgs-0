From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8126: init at 10.016.00
Date: Fri, 14 Nov 2025 22:20:51 +0000
Message-ID: <461732.patch.3af28d63b9d6@nixpkgs.nixlore.dev>
In-Reply-To: <461732@nixpkgs.nixlore.dev>
References: <461732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461732/commits/3af28d63b9d671e31b28ee42018f0a60357d7a86
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8126/default.nix | 45 ++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix           |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rtl8126/default.nix

diff --git a/pkgs/os-specific/linux/rtl8126/default.nix b/pkgs/os-specific/linux/rtl8126/default.nix
new file mode 100644
index 000000000000..b66e4d27e671
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8126/default.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rtl8126";
+  version = "${kernel.version}-${finalAttrs.src.tag}";
+
+  src = fetchFromGitHub {
+    owner = "openwrt";
+    repo = "rtl8126";
+    tag = "10.016.00";
+    hash = "sha256-Smf512av6B8b5dAwOLVRelBf6goLdLqSJ0bLCf+f2b8=";
+  };
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KERNELRELEASE=${kernel.modDirVersion}"
+    "-C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+
+  buildFlags = [
+    "ENABLE_FIBER_SUPPORT=y"
+    "ENABLE_PTP_SUPPORT=y"
+    "ENABLE_RSS_SUPPORT=y"
+    "ENABLE_USE_FIRMWARE_FILE=y"
+  ];
+  buildTargets = [ "modules" ];
+
+  installFlags = [ "INSTALL_MOD_PATH=$(out)" ];
+  installTargets = [ "modules_install" ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Realtek RTL8126 5GbE PCIe driver";
+    homepage = "https://github.com/openwrt/rtl8126";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.azahi ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 121f344a22b1..52c96adf954b 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -503,6 +503,8 @@ in
 
         r8168 = callPackage ../os-specific/linux/r8168 { };
 
+        rtl8126 = callPackage ../os-specific/linux/rtl8126 { };
+
         rtl8188eus-aircrack = callPackage ../os-specific/linux/rtl8188eus-aircrack { };
 
         rtl8192eu = callPackage ../os-specific/linux/rtl8192eu { };
