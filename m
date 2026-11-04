From: "Jeremy Rempel" <git@jrempel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] simagic-ff: init at 2.0.0-unstable-2026-09-27
Date: Wed, 04 Nov 2026 00:58:14 +0000
Message-ID: <582938.patch.5a3383b68b14@nixpkgs.nixlore.dev>
In-Reply-To: <582938@nixpkgs.nixlore.dev>
References: <582938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582938/commits/5a3383b68b14040c64e7de90a1a50927bd1cce7b
X-GitHub-Login: jeremyrempel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the Simagic force feedback kernel driver with Alpha and Evo device access rules and an upstream Git updater.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../linux/simagic-ff/70-simagic.rules         |  7 +++
 pkgs/os-specific/linux/simagic-ff/default.nix | 50 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  1 +
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/os-specific/linux/simagic-ff/70-simagic.rules
 create mode 100644 pkgs/os-specific/linux/simagic-ff/default.nix

diff --git a/pkgs/os-specific/linux/simagic-ff/70-simagic.rules b/pkgs/os-specific/linux/simagic-ff/70-simagic.rules
new file mode 100644
index 000000000000..1e6202ca1697
--- /dev/null
+++ b/pkgs/os-specific/linux/simagic-ff/70-simagic.rules
@@ -0,0 +1,7 @@
+# Grant access before systemd's seat-late rules run.
+SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="0522", TAG+="uaccess"
+SUBSYSTEM=="input", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="0522", TAG+="uaccess"
+
+# Simagic Evo wheelbases.
+SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3670", ATTRS{idProduct}=="050[012]", TAG+="uaccess"
+SUBSYSTEM=="input", ATTRS{idVendor}=="3670", ATTRS{idProduct}=="050[012]", TAG+="uaccess"
diff --git a/pkgs/os-specific/linux/simagic-ff/default.nix b/pkgs/os-specific/linux/simagic-ff/default.nix
new file mode 100644
index 000000000000..856dad8ed4dc
--- /dev/null
+++ b/pkgs/os-specific/linux/simagic-ff/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "simagic-ff";
+  version = "2.0.0-unstable-2026-09-27";
+
+  src = fetchFromGitHub {
+    owner = "JacKeTUs";
+    repo = "simagic-ff";
+    rev = "6fa8c4bc6e9ad09e3913630978f742785fdf6428";
+    hash = "sha256-TvYMBSdaCYC383EgiaRJNRO23aN8lGXhQJSXTVY4T2k=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+  strictDeps = true;
+
+  # Build through Kbuild directly, avoiding the host kernel and depmod.
+  makeFlags = kernelModuleMakeFlags ++ [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+  buildFlags = [ "modules" ];
+  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
+  installTargets = [ "modules_install" ];
+
+  postInstall = ''
+    install -Dm644 ${./70-simagic.rules} "$out/lib/udev/rules.d/70-simagic.rules"
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Force feedback driver for Simagic wheelbases";
+    homepage = "https://github.com/JacKeTUs/simagic-ff";
+    license = with lib.licenses; [
+      gpl2Only
+      gpl2Plus
+    ];
+    maintainers = [ lib.maintainers.jeremyrempel ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index b875144364c1..d7fed696f9ac 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -369,6 +369,7 @@ in
         nct6687d = callPackage ../os-specific/linux/nct6687d { };
 
         hid-fanatecff = callPackage ../os-specific/linux/hid-fanatecff { };
+        simagic-ff = callPackage ../os-specific/linux/simagic-ff { };
 
         new-lg4ff = callPackage ../os-specific/linux/new-lg4ff { };
 
