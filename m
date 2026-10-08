From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] linuxPackages.rebuildImage: init helper to rebuild kernel images
Date: Thu, 08 Oct 2026 18:10:37 +0000
Message-ID: <571813.patch.70b7136564cc@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/70b7136564ccc1f759ede04d03ea6d298d0fdb12
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/rebuild-image.nix            | 56 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/rebuild-image.nix

diff --git a/pkgs/os-specific/linux/kernel/rebuild-image.nix b/pkgs/os-specific/linux/kernel/rebuild-image.nix
new file mode 100644
index 000000000000..a96a38d0abe1
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/rebuild-image.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  kernel,
+}:
+
+{
+  target ? kernel.target,
+}:
+
+let
+  inherit (kernel) stdenv;
+in
+
+stdenv.mkDerivation {
+  pname = "linux-image";
+  inherit (kernel)
+    version
+    __structuredAttrs
+    enableParallelBuilding
+    hardeningDisable
+    installFlags
+    depsBuildBuild
+    nativeBuildInputs
+    makeFlags
+    stripDebugList
+    ;
+
+  src = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  buildFlags = [
+    target
+
+    # The kernel image targets depend on `vmlinux`, which is a phony
+    # target pulling in all the kernel sources and intermediate build
+    # outputs. We preserved the necessary files in the original kernel
+    # build and don’t want to do the whole thing again, so tell Make to
+    # assume that it doesn’t need rebuilding.
+    #
+    # We need to override `MAKE` here because Make deliberately doesn’t
+    # propagate `--assume-old=` to sub‐Makes, and ignores it in
+    # `MAKEFLAGS`.
+    "MAKE=$(MAKE_COMMAND) --assume-old=vmlinux${lib.optionalString stdenv.hostPlatform.isx86 " --assume-old=vmlinux.unstripped"}"
+  ];
+
+  installTargets = [ (kernel.installTargetFor target) ];
+
+  dontConfigure = true;
+
+  env = kernel.env // {
+    buildRoot = ".";
+  };
+
+  meta = kernel.meta // {
+    description = kernel.meta.description + " (image)";
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index bf483fe0105d..2cdf5685ff4d 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -238,6 +238,8 @@ in
         inherit (pkgs) oci-seccomp-bpf-hook; # added 2022-11
         inherit (pkgs) dpdk; # added 2024-03
 
+        rebuildImage = callPackage ../os-specific/linux/kernel/rebuild-image.nix { };
+
         acer-wmi-battery = callPackage ../os-specific/linux/acer-wmi-battery { };
 
         acpi_call = callPackage ../os-specific/linux/acpi-call { };
