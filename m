From: "Lowis" <l12raptor@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] slimbook_qc71_laptop: init at 0-unstable-2026-07-23
Date: Wed, 02 Sep 2026 23:56:28 +0000
Message-ID: <559326.patch.0a01d8e5c004@nixpkgs.nixlore.dev>
In-Reply-To: <559326@nixpkgs.nixlore.dev>
References: <559326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559326/commits/0a01d8e5c004276736970f7026eadd4aa951bd0b
X-GitHub-Login: L12Raptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/slimbook_qc71_laptop/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/os-specific/linux/slimbook_qc71_laptop/default.nix

diff --git a/pkgs/os-specific/linux/slimbook_qc71_laptop/default.nix b/pkgs/os-specific/linux/slimbook_qc71_laptop/default.nix
new file mode 100644
index 000000000000..8d81d7b9e7aa
--- /dev/null
+++ b/pkgs/os-specific/linux/slimbook_qc71_laptop/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qc71_laptop";
+  version = "0-unstable-2026-07-23";
+
+  src = fetchFromGitHub {
+    owner = "Slimbook-Team";
+    repo = "qc71_laptop";
+    rev = "7eaaeed9fab43c5852dc156532952ae891cc22d8";
+    hash = "sha256-ciLtofIm6UJhoQ195pKE2bPHupraSWP0x+l2kXH5SNY=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "VERSION=${version}"
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D qc71_laptop.ko -t $out/lib/modules/${kernel.modDirVersion}/extra
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Linux kernel platform driver for QC71 based Slimbook laptops";
+    homepage = "https://github.com/Slimbook-Team/qc71_laptop";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ l12raptor ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 4d01ae53eb59..58e058f8bbbc 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -626,6 +626,8 @@ in
 
         xpad-noone = callPackage ../os-specific/linux/xpad-noone { };
 
+        slimbook_qc71_laptop = callPackage ../os-specific/linux/slimbook_qc71_laptop { };
+
       }
       // lib.optionalAttrs config.allowAliases {
         zfs = throw "linuxPackages.zfs has been removed, use zfs_* instead, or linuxPackages.\${pkgs.zfs.kernelModuleAttribute}"; # added 2025-01-23
