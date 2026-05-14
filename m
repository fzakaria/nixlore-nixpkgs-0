From: "William Artero" <git@artero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.r8127: init at 11.015.00
Date: Thu, 14 May 2026 16:13:14 +0000
Message-ID: <520140.patch.6365bfda8917@nixpkgs.nixlore.dev>
In-Reply-To: <520140@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140/commits/6365bfda89177e749283f437233738c7f30a165c
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8127/default.nix | 58 ++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix         |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/os-specific/linux/r8127/default.nix

diff --git a/pkgs/os-specific/linux/r8127/default.nix b/pkgs/os-specific/linux/r8127/default.nix
new file mode 100644
index 000000000000..2ef131975a45
--- /dev/null
+++ b/pkgs/os-specific/linux/r8127/default.nix
@@ -0,0 +1,58 @@
+{
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "r8127";
+  version = "11.015.00";
+
+  src = fetchFromGitHub {
+    owner = "openwrt";
+    repo = "rtl8127";
+    tag = finalAttrs.version;
+    hash = "sha256-U0i/IxB7EiiHGulwI4TdYeaOpHq8v4JBSTVZ0qMbcx0=";
+  };
+
+  hardeningDisable = [
+    "pic"
+  ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  prePatch = ''
+    substituteInPlace Makefile \
+      --replace-fail /lib/modules/ "${kernel.dev}/lib/modules/" \
+      --replace-fail '$(shell uname -r)' "${kernel.modDirVersion}" \
+      ;
+  '';
+
+  makeFlags = kernelModuleMakeFlags;
+
+  enableParallelBuilding = true;
+
+  buildFlags = [ "modules" ];
+
+  installPhase =
+    let
+      modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek/r8127";
+    in
+    ''
+      runHook preInstall
+
+      install -Dm0644 *.ko -t ${modDestDir}
+
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "Realtek 8127 10G Ethernet driver";
+    homepage = "https://github.com/openwrt/rtl8127";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.wwmoraes ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index fb5e3498c376..d088bf651da5 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -437,6 +437,8 @@ in
 
         r8125 = callPackage ../os-specific/linux/r8125 { };
 
+        r8127 = callPackage ../os-specific/linux/r8127 { };
+
         r8168 = callPackage ../os-specific/linux/r8168 { };
 
         rtl8188eus-aircrack = callPackage ../os-specific/linux/rtl8188eus-aircrack { };
