From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.r8126: init at 10.016.00
Date: Mon, 15 Sep 2025 13:53:49 +0000
Message-ID: <443168.patch.3e35732909ac@nixpkgs.nixlore.dev>
In-Reply-To: <443168@nixpkgs.nixlore.dev>
References: <443168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443168/commits/3e35732909ac8dde51700e81a3e06fed2317e253
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8126/default.nix | 51 ++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix         |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/os-specific/linux/r8126/default.nix

diff --git a/pkgs/os-specific/linux/r8126/default.nix b/pkgs/os-specific/linux/r8126/default.nix
new file mode 100644
index 000000000000..46fd5e876808
--- /dev/null
+++ b/pkgs/os-specific/linux/r8126/default.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "r8126";
+  version = "10.016.00";
+
+  src = fetchFromGitHub {
+    owner = "openwrt";
+    repo = "rtl8126";
+    tag = finalAttrs.version;
+    hash = "sha256-Smf512av6B8b5dAwOLVRelBf6goLdLqSJ0bLCf+f2b8=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  preBuild = ''
+    substituteInPlace Makefile --replace-fail "BASEDIR :=" "BASEDIR ?="
+    substituteInPlace Makefile --replace-fail "modules_install" "INSTALL_MOD_PATH=$out modules_install"
+  '';
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "BASEDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
+  ];
+
+  buildFlags = [ "modules" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek
+    cp r8126.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/openwrt/rtl8126";
+    description = "Realtek r8126 5G Ethernet driver";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.andresilva ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d64f7f282c8e..db0632154aa5 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -509,6 +509,8 @@ in
 
         r8125 = callPackage ../os-specific/linux/r8125 { };
 
+        r8126 = callPackage ../os-specific/linux/r8126 { };
+
         r8168 = callPackage ../os-specific/linux/r8168 { };
 
         rtl8188eus-aircrack = callPackage ../os-specific/linux/rtl8188eus-aircrack { };
