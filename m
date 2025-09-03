From: "u2x1" <u2x1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl8852cu: init at `15788c8`
Date: Wed, 03 Sep 2025 16:18:01 +0000
Message-ID: <439899.patch.0af2992063ea@nixpkgs.nixlore.dev>
In-Reply-To: <439899@nixpkgs.nixlore.dev>
References: <439899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439899/commits/0af2992063ea4af410ea3802a9148811d8b446ce
X-GitHub-Login: u2x1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8852cu/default.nix | 71 ++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix             |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rtl8852cu/default.nix

diff --git a/pkgs/os-specific/linux/rtl8852cu/default.nix b/pkgs/os-specific/linux/rtl8852cu/default.nix
new file mode 100644
index 000000000000..a9694b0536a9
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8852cu/default.nix
@@ -0,0 +1,71 @@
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
+  version = "${kernel.version}-unstable-20240510";
+
+  src = fetchFromGitHub {
+    owner = "morrownr";
+    repo = "rtl8852cu-20240510";
+    rev = "15788c86a7ae14dd74cac7e475b6f4a9953a2c8c";
+    hash = "sha256-nd6SoIG28Y29OXlwofrIqH8UNBVq9/TVsapX+ADuw10=";
+  };
+
+  nativeBuildInputs = [
+    bc
+    nukeReferences
+  ]
+  ++ kernel.moduleBuildDependencies;
+  hardeningDisable = [
+    "pic"
+    "format"
+  ];
+
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace-fail /sbin/depmod \# \
+      --replace-fail '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/" \
+      --replace-fail 'cp -f $(MODULE_NAME).conf /etc/modprobe.d' "" \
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
+  env.NIX_CFLAGS_COMPILE = "-Wno-designated-init"; # Similar to 79c1cf6
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Driver for Realtek rtl8852cu and rtl8832cu chipsets";
+    homepage = "https://github.com/morrownr/rtl8852cu-20240510";
+    license = lib.licenses.gpl2Only;
+    platforms = [ "x86_64-linux" ];
+    broken = kernel.kernelOlder "6" && kernel.isHardened; # Similar to 79c1cf6
+    maintainers = with lib.maintainers; [ u2x1 ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 26829450d243..91c56c605bc1 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -529,6 +529,8 @@ in
 
         rtl8852bu = callPackage ../os-specific/linux/rtl8852bu { };
 
+        rtl8852cu = callPackage ../os-specific/linux/rtl8852cu { };
+
         rtl88xxau-aircrack = callPackage ../os-specific/linux/rtl88xxau-aircrack { };
 
         rtl8821au = callPackage ../os-specific/linux/rtl8821au { };
