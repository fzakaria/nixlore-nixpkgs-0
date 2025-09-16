From: "Cryolitia PukNgae" <cryolitia@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aic8800{,firmware}: init at 4.0+git20250410.b99ca8b6-4deepin2
Date: Tue, 16 Sep 2025 17:38:07 +0000
Message-ID: <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520/commits/6e16b6370e7f7bd26d80fab5e5e4237b3455bb59
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Cryolitia PukNgae <cryolitia@deepin.org>
---
 pkgs/by-name/ai/aic8800-firmware/package.nix | 37 ++++++++++++
 pkgs/os-specific/linux/aic8800/default.nix   | 61 ++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix             |  2 +
 3 files changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ai/aic8800-firmware/package.nix
 create mode 100644 pkgs/os-specific/linux/aic8800/default.nix

diff --git a/pkgs/by-name/ai/aic8800-firmware/package.nix b/pkgs/by-name/ai/aic8800-firmware/package.nix
new file mode 100644
index 000000000000..3409a3912b7c
--- /dev/null
+++ b/pkgs/by-name/ai/aic8800-firmware/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "aic8800-firmware";
+  version = "4.0+git20250410.b99ca8b6-4deepin2";
+
+  src = fetchFromGitHub {
+    owner = "deepin-community";
+    repo = "aic8800";
+    rev = finalAttrs.version;
+    hash = "sha256-6MRfsuz+dzBvcmZ1gx1h8S/Xjr05ZbLftgb3RJ7Kp3k=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/firmware/aic8800_fw/
+    cp -rv firmware/* $out/lib/firmware/aic8800_fw/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/deepin-community/aic8800";
+    description = "Aicsemi aic8800 Wi-Fi driver firmware";
+    # Yes, it's unfree. The vendor doesn't provide a redistributable license.
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ Cryolitia ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/os-specific/linux/aic8800/default.nix b/pkgs/os-specific/linux/aic8800/default.nix
new file mode 100644
index 000000000000..e8189e0d30db
--- /dev/null
+++ b/pkgs/os-specific/linux/aic8800/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  kernel,
+  kernelModuleMakeFlags,
+  dpkg,
+  aic8800-firmware,
+}:
+let
+  variant = [
+    "pcie"
+    "sdio"
+    "usb"
+  ];
+in
+stdenv.mkDerivation {
+  name = "aic8800";
+  version = aic8800-firmware.version;
+  src = aic8800-firmware.src;
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ dpkg ];
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  outputs = [ "out" ] ++ variant;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/
+  ''
+  + lib.strings.concatLines (
+    lib.lists.forEach variant (
+      name:
+      let
+        directory = "lib/modules/${kernel.modDirVersion}/kernel/drivers/aic8800_${lib.strings.toUpper name}";
+      in
+      ''
+        find ./src/"${lib.strings.toUpper name}"/ -name "*.ko" -exec install {} -Dm444 -v -t ${placeholder name}/${directory} \;
+        ln -sv ${placeholder name}/${directory} $out/${directory}
+      ''
+    )
+  )
+  + ''
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/deepin-community/aic8800";
+    description = "Aicsemi aic8800 Wi-Fi driver";
+    # https://github.com/radxa-pkg/aic8800/issues/54
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Cryolitia ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 96a9f223aa00..c9eee6830851 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -694,6 +694,8 @@ in
 
         xpad-noone = callPackage ../os-specific/linux/xpad-noone { };
 
+        aic8800 = callPackage ../os-specific/linux/aic8800 { };
+
       }
       // lib.optionalAttrs config.allowAliases {
         zfs = throw "linuxPackages.zfs has been removed, use zfs_* instead, or linuxPackages.\${pkgs.zfs.kernelModuleAttribute}"; # added 2025-01-23
