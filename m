From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.litex: init 2025.12
Date: Sat, 17 Jan 2026 03:05:20 +0000
Message-ID: <480895.patch.1315d6c078b3@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/1315d6c078b3edf2f8d5106a11c9b6a4bec08d52
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litex/default.nix          |  43 ++++++
 .../python-modules/litex/fix-impure.patch     | 136 ++++++++++++++++++
 .../python-modules/litex/fix-toolchain.patch  |  37 +++++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 218 insertions(+)
 create mode 100644 pkgs/development/python-modules/litex/default.nix
 create mode 100644 pkgs/development/python-modules/litex/fix-impure.patch
 create mode 100644 pkgs/development/python-modules/litex/fix-toolchain.patch

diff --git a/pkgs/development/python-modules/litex/default.nix b/pkgs/development/python-modules/litex/default.nix
new file mode 100644
index 000000000000..4ccad15bc43c
--- /dev/null
+++ b/pkgs/development/python-modules/litex/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  migen,
+  pyserial,
+  requests,
+}:
+buildPythonPackage rec {
+  pname = "litex";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "litex";
+    tag = version;
+    hash = "sha256-KtIKB6FAqVKjZXLNG9uV8QjLJqDI3qT2x0XXnE+3aRs=";
+  };
+
+  patches = [
+    ./fix-impure.patch
+    ./fix-toolchain.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    migen
+    pyserial
+    requests
+  ];
+
+  meta = {
+    description = "Provides a convenient and efficient infrastructure to create FPGA Cores/SoCs";
+    homepage = "https://github.com/enjoy-digital/litex";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
diff --git a/pkgs/development/python-modules/litex/fix-impure.patch b/pkgs/development/python-modules/litex/fix-impure.patch
new file mode 100644
index 000000000000..27cb0bac8c06
--- /dev/null
+++ b/pkgs/development/python-modules/litex/fix-impure.patch
@@ -0,0 +1,136 @@
+--- a/litex/soc/cores/cpu/vexriscv_smp/core.py 2026-01-16 23:27:51.148061993 -0800
++++ b/litex/soc/cores/cpu/vexriscv_smp/core.py 2026-01-16 23:27:47.742045667 -0800
+@@ -6,6 +6,9 @@
+ # SPDX-License-Identifier: BSD-2-Clause
+ 
+ import os
++import tempfile
++import stat
++import shutil
+ import subprocess
+ 
+ from migen import *
+@@ -216,7 +219,6 @@
+         VexRiscvSMP.hardware_breakpoints = 1
+         VexRiscvSMP.coherent_dma = False
+         VexRiscvSMP.generate_cluster_name()
+-        VexRiscvSMP.generate_netlist()
+ 
+         # Single cores.
+         for data_width in [None, 16, 32, 64, 128]:
+@@ -239,12 +241,10 @@
+             # Without DMA.
+             VexRiscvSMP.coherent_dma   = False
+             VexRiscvSMP.generate_cluster_name()
+-            VexRiscvSMP.generate_netlist()
+ 
+             # With DMA.
+             VexRiscvSMP.coherent_dma   = True
+             VexRiscvSMP.generate_cluster_name()
+-            VexRiscvSMP.generate_netlist()
+ 
+             # High cache amount.
+             VexRiscvSMP.dcache_size    = 8192
+@@ -261,12 +261,10 @@
+             # Without DMA.
+             VexRiscvSMP.coherent_dma = False
+             VexRiscvSMP.generate_cluster_name()
+-            VexRiscvSMP.generate_netlist()
+ 
+             # With DMA.
+             VexRiscvSMP.coherent_dma = True
+             VexRiscvSMP.generate_cluster_name()
+-            VexRiscvSMP.generate_netlist()
+ 
+         # Multi cores.
+         for core_count in [2,4]:
+@@ -280,13 +278,16 @@
+             VexRiscvSMP.coherent_dma   = True
+             VexRiscvSMP.cpu_count      = core_count
+             VexRiscvSMP.generate_cluster_name()
+-            VexRiscvSMP.generate_netlist()
+ 
+     # Netlist Generation.
+     @staticmethod
+     def generate_netlist():
+         print(f"Generating cluster netlist")
+         vdir = get_data_mod("cpu", "vexriscv_smp").data_location
++
++        tmpdir = tempfile.mkdtemp(prefix="vexriscv-sbt-")
++        nldir = os.path.join(tmpdir, "netlist")
++
+         gen_args = []
+         if(VexRiscvSMP.coherent_dma):
+             gen_args.append("--coherent-dma")
+@@ -310,14 +311,45 @@
+         gen_args.append(f"--cpu-per-fpu={VexRiscvSMP.cpu_per_fpu}")
+         gen_args.append(f"--rvc={VexRiscvSMP.with_rvc}")
+         gen_args.append(f"--netlist-name={VexRiscvSMP.cluster_name}")
+-        gen_args.append(f"--netlist-directory={vdir}")
++        gen_args.append(f"--netlist-directory={nldir}")
+         gen_args.append(f"--dtlb-size={VexRiscvSMP.dtlb_size}")
+         gen_args.append(f"--itlb-size={VexRiscvSMP.itlb_size}")
+         gen_args.append(f"--jtag-tap={VexRiscvSMP.jtag_tap}")
+ 
+-        cmd = 'cd {path} && sbt "runMain vexriscv.demo.smp.VexRiscvLitexSmpClusterCmdGen {args}"'.format(path=os.path.join(vdir, "ext", "VexRiscv"), args=" ".join(gen_args))
++        workdir = os.path.join(tmpdir, "VexRiscv")
++
++        for name in ["VexRiscv", "SpinalHDL"]:
++            srcdir = os.path.join(vdir, "ext", name)
++            shutil.copytree(srcdir, os.path.join(tmpdir, name), dirs_exist_ok=True)
++
++            for root, dirs, files in os.walk(os.path.join(tmpdir, name)):
++                os.chmod(root, stat.S_IRWXU)
++                for d in dirs:
++                    os.chmod(os.path.join(root, d), stat.S_IRWXU)
++                for f in files:
++                    os.chmod(os.path.join(root, f), stat.S_IRWXU)
++
++        cmd = 'cd {path} && sbt ++compile'.format(
++            path=os.path.join(tmpdir, "SpinalHDL")
++        )
+         subprocess.check_call(cmd, shell=True)
+ 
++        plugin_dst = os.path.join(tmpdir, "SpinalHDL", "target", "scala-2.12")
++
++        os.makedirs(plugin_dst, exist_ok=True)
++
++        plugin_src = os.path.join(tmpdir, "SpinalHDL", "idslplugin", "target", "scala-2.12")
++        for file in os.listdir(plugin_src):
++            if file.startswith("spinalhdl-idsl-plugin") and file.endswith(".jar"):
++                shutil.copy(os.path.join(plugin_src, file), plugin_dst)
++
++        cmd = 'cd {path} && sbt "runMain vexriscv.demo.smp.VexRiscvLitexSmpClusterCmdGen {args}"'.format(
++            path=workdir,
++            args=" ".join(gen_args)
++        )
++        subprocess.check_call(cmd, shell=True)
++        return nldir
++
+ 
+     def __init__(self, platform, variant):
+         self.platform         = platform
+@@ -433,8 +465,7 @@
+     def add_sources(self, platform):
+         vdir = get_data_mod("cpu", "vexriscv_smp").data_location
+         print(f"VexRiscv cluster : {self.cluster_name}")
+-        if not os.path.exists(os.path.join(vdir, self.cluster_name + ".v")):
+-            self.generate_netlist()
++        nldir = self.generate_netlist()
+ 
+ 
+         # Add RAM.
+@@ -452,7 +483,7 @@
+         platform.add_source(os.path.join(vdir, ram_filename), "verilog")
+ 
+         # Add Cluster.
+-        cluster_filename = os.path.join(vdir,  self.cluster_name + ".v")
++        cluster_filename = os.path.join(nldir,  self.cluster_name + ".v")
+         def add_synthesis_define(filename):
+             """Add SYNTHESIS define to verilog for toolchains requiring it, ex Gowin"""
+             synthesis_define = "`define SYNTHESIS\n"
+@@ -589,4 +620,3 @@
+ 
+         # Add verilog sources
+         self.add_sources(self.platform)
+-
diff --git a/pkgs/development/python-modules/litex/fix-toolchain.patch b/pkgs/development/python-modules/litex/fix-toolchain.patch
new file mode 100644
index 000000000000..f44be430c684
--- /dev/null
+++ b/pkgs/development/python-modules/litex/fix-toolchain.patch
@@ -0,0 +1,37 @@
+--- a/litex/soc/software/libc/Makefile 2026-01-17 00:49:47.966438824 -0800
++++ b/litex/soc/software/libc/Makefile 2026-01-17 00:49:09.146388983 -0800
+@@ -18,9 +18,9 @@
+ define CROSSFILE
+ [binaries]
+ c     = $(MESON_CROSS_CC)
+-ar    = '$(TRIPLE)-gcc-ar'
++ar    = '$(TRIPLE)-ar'
+ as    = '$(TRIPLE)-as'
+-nm    = '$(TRIPLE)-gcc-nm'
++nm    = '$(TRIPLE)-nm'
+ strip = '$(TRIPLE)-strip'
+ 
+ [host_machine]
+@@ -40,9 +40,11 @@
+ 
+ __libc.a: cross.txt
+ 	cp -a $(PICOLIBC_DIRECTORY) $(BUILDINC_DIRECTORY)/../picolibc_src
++	chmod -R u+w $(BUILDINC_DIRECTORY)/../picolibc_src
+ 
+ 	if [ -d "$(LIBC_DIRECTORY)/$(CPUFAMILY)" ]; then \
+ 		cp $(LIBC_DIRECTORY)/$(CPUFAMILY)/* $(BUILDINC_DIRECTORY)/../picolibc_src/newlib/libc/machine/$(CPUFAMILY)/ ;\
++		chmod -R u+w $(BUILDINC_DIRECTORY)/../picolibc_src/newlib/libc/machine/$(CPUFAMILY)/ ;\
+ 	fi
+ 
+ 	meson $(BUILDINC_DIRECTORY)/../picolibc_src \
+--- a/litex/soc/software/common.mak	2026-01-17 01:18:04.295359920 -0800
++++ b/litex/soc/software/common.mak	2026-01-17 01:17:04.555550547 -0800
+@@ -15,7 +15,7 @@
+ CC_normal      := $(CCACHE) $(TARGET_PREFIX)gcc -std=gnu99
+ CX_normal      := $(CCACHE) $(TARGET_PREFIX)g++
+ endif
+-AR_normal      := $(TARGET_PREFIX)gcc-ar
++AR_normal      := $(TARGET_PREFIX)ar
+ LD_normal      := $(TARGET_PREFIX)ld
+ OBJCOPY_normal := $(TARGET_PREFIX)objcopy
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 759ae0c51e3e..9bff8056c5a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8822,6 +8822,8 @@ self: super: with self; {
 
   litestar-htmx = callPackage ../development/python-modules/litestar-htmx { };
 
+  litex = callPackage ../development/python-modules/litex { };
+
   littleutils = callPackage ../development/python-modules/littleutils { };
 
   livekit-api = callPackage ../development/python-modules/livekit-api { };
