From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] linuxPackages.acer-wmi-battery: init at 0.1.0-unstable-2025-04-24
Date: Wed, 06 Aug 2025 11:24:20 +0000
Message-ID: <431422.patch.4efc4d386ca0@nixpkgs.nixlore.dev>
In-Reply-To: <431422@nixpkgs.nixlore.dev>
References: <431422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431422/commits/4efc4d386ca06b51737a65c1cc53172254f45130
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87cb7095bf72d5ca444e75dc7e92278e812022f8)
---
 .../linux/acer-wmi-battery/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/os-specific/linux/acer-wmi-battery/default.nix

diff --git a/pkgs/os-specific/linux/acer-wmi-battery/default.nix b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
new file mode 100644
index 000000000000..5eac3ff6a1a3
--- /dev/null
+++ b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+}:
+
+let
+  release = "0.1.0-unstable-2025-04-24";
+
+in
+stdenv.mkDerivation {
+  pname = "acer-wmi-battery";
+  version = "${kernel.version}-${release}";
+
+  src = fetchFromGitHub {
+    owner = "frederik-h";
+    repo = "acer-wmi-battery";
+    rev = "0889d3ea54655eaa88de552b334911ce7375952f";
+    hash = "sha256-mI6Ob9BmNfwqT3nndWf3jkz8f7tV10odkTnfApsNo+A=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '/lib/modules/$(shell uname -r)/build' ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build
+  '';
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    find . -name '*.ko' -exec xz -f {} \;
+    install -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86 *.ko.xz
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Driver for the Acer WMI battery health control interface";
+    homepage = "https://github.com/frederik-h/acer-wmi-battery";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 443a25b906b4..317fe399ecdf 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -364,6 +364,8 @@ in
         inherit (pkgs) oci-seccomp-bpf-hook; # added 2022-11
         inherit (pkgs) dpdk; # added 2024-03
 
+        acer-wmi-battery = callPackage ../os-specific/linux/acer-wmi-battery { };
+
         acpi_call = callPackage ../os-specific/linux/acpi-call { };
 
         ajantv2 = callPackage ../os-specific/linux/ajantv2 { };
