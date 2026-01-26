From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.btf: init
Date: Mon, 26 Jan 2026 15:50:23 +0000
Message-ID: <484057.patch.e12987f4182d@nixpkgs.nixlore.dev>
In-Reply-To: <484057@nixpkgs.nixlore.dev>
References: <484057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484057/commits/e12987f4182d9c634e26782c95ece27c91cedc5e
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/btf/default.nix | 28 ++++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix       |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/linux/btf/default.nix

diff --git a/pkgs/os-specific/linux/btf/default.nix b/pkgs/os-specific/linux/btf/default.nix
new file mode 100644
index 000000000000..331498314994
--- /dev/null
+++ b/pkgs/os-specific/linux/btf/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  kernel,
+  bpftools,
+}:
+
+stdenv.mkDerivation {
+  pname = "btf";
+  inherit (kernel) version;
+
+  nativeBuildInputs = [ bpftools ];
+
+  dontUnpack = true;
+
+  buildPhase = ''
+    objcopy --dump-section .BTF=btf ${lib.getDev kernel}/vmlinux /dev/null
+    mkdir -p $out/include
+    bpftool btf dump file btf format c > $out/include/vmlinux.h
+  '';
+
+  meta = {
+    description = "Kernel headers generated from embedded BTF";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ artemist ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 43335fb607bd..a876d3b67a55 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -371,6 +371,8 @@ in
         # unreleased changes to the module build process.
         bcachefs = callPackage pkgs.bcachefs-tools.kernelModule { };
 
+        btf = callPackage ../os-specific/linux/btf { };
+
         ch9344 = callPackage ../os-specific/linux/ch9344 { };
 
         chipsec = callPackage ../by-name/ch/chipsec/package.nix {
