From: "NullString1" <kernd2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rtl8852cu: init at 2025-12-28
Date: Wed, 11 Feb 2026 20:22:21 +0000
Message-ID: <489524.patch.fb3057ab9152@nixpkgs.nixlore.dev>
In-Reply-To: <489524@nixpkgs.nixlore.dev>
References: <489524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489524/commits/fb3057ab915238c055ff1b183e65769d5fb14904
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8852cu/default.nix | 72 ++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix             |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rtl8852cu/default.nix

diff --git a/pkgs/os-specific/linux/rtl8852cu/default.nix b/pkgs/os-specific/linux/rtl8852cu/default.nix
new file mode 100644
index 000000000000..db4067301ad3
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8852cu/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  bc,
+  nukeReferences,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rtl8852cu";
+  version = "${kernel.version}-unstable-2025-12-28";
+
+  src = fetchFromGitHub {
+    owner = "morrownr";
+    repo = "rtl8852cu-20240510";
+    rev = "df11acdb628b1c781d34101a998ae2ed606190a0";
+    hash = "sha256-SXAPaDXY04RGs8DhUf9AKZV9qBLZITjLtW5LAYvlBOY=";
+  };
+
+  nativeBuildInputs = [
+    bc
+    nukeReferences
+  ]
+  ++ kernel.moduleBuildDependencies;
+
+  hardeningDisable = [
+    "pic"
+    "format"
+  ];
+
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace-fail /sbin/depmod \# \
+      --replace-fail '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/" \
+      --replace-fail 'cp -f $(MODULE_NAME).conf /etc/modprobe.d' \
+        'mkdir -p $out/etc/modprobe.d && cp -f $(MODULE_NAME).conf $out/etc/modprobe.d' \
+      --replace-fail "sh edit-options.sh" ""
+    substituteInPlace ./platform/i386_pc.mk \
+      --replace-fail /lib/modules "${kernel.dev}/lib/modules"
+  '';
+
+  makeFlags = [
+    "ARCH=${stdenv.hostPlatform.linuxArch}"
+    ("CONFIG_PLATFORM_I386_PC=" + (if stdenv.hostPlatform.isx86 then "y" else "n"))
+    ("CONFIG_PLATFORM_ARM_RPI=" + (if stdenv.hostPlatform.isAarch then "y" else "n"))
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+  ];
+
+  preInstall = ''
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+    mkdir -p "$out/usr/lib/systemd/system-sleep"
+  '';
+
+  postInstall = ''
+    nuke-refs $out/lib/modules/*/kernel/net/wireless/*.ko
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-designated-init";
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Driver for Realtek RTL8852CU (802.11ax) USB Wi-Fi adapter";
+    homepage = "https://github.com/morrownr/rtl8852cu-20240510";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    broken = kernel.kernelOlder "6" && kernel.isHardened;
+    maintainers = with lib.maintainers; [ nullstring1 ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index ee208018b454..6efbf5f90c0e 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -532,6 +532,8 @@ in
 
         rtl8852bu = callPackage ../os-specific/linux/rtl8852bu { };
 
+        rtl8852cu = callPackage ../os-specific/linux/rtl8852cu { };
+
         rtl88xxau-aircrack = callPackage ../os-specific/linux/rtl88xxau-aircrack { };
 
         rtl8821au = callPackage ../os-specific/linux/rtl8821au { };
