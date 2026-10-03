From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.ebpf-headers: init
Date: Sat, 03 Oct 2026 12:45:01 +0000
Message-ID: <569786.patch.2d750e59d690@nixpkgs.nixlore.dev>
In-Reply-To: <569786@nixpkgs.nixlore.dev>
References: <569786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569786/commits/2d750e59d6909c408ad6fe610f8523cb1c8e870c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose, per kernel package set, a vmlinux.h extracted from that kernel's
BTF (bpftool btf dump on $dev/vmlinux). This is the pure equivalent of
systemd's vmlinux-h=generated, which reads /sys/kernel/btf/vmlinux, and
it lets BPF CO-RE consumers compile against the kernel they run on
instead of a synthetic one.

More on this: BPF CO-RE is not yet a complete solution for a stable BPF
ABI. At the time of writing, CO-RE is only about offset/type relocation.
The history of the kernel private ABI evolution has shown this is not
enough, e.g. task_struct->utime/stime jiffies → nsecs after 4.6.
Operational expertise of BPF CO-RE is not great at the moment as well:
BPF verifier bugs can lead to rejection of valid programs, see
https://ebpfchirp.substack.com/p/why-does-my-ebpf-program-work-on.

For reminders, BTF is arch independent, so cross builds are fine.
---
 .../os-specific/linux/kernel/ebpf-headers.nix | 29 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  9 ++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/ebpf-headers.nix

diff --git a/pkgs/os-specific/linux/kernel/ebpf-headers.nix b/pkgs/os-specific/linux/kernel/ebpf-headers.nix
new file mode 100644
index 000000000000..559f237d62d2
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/ebpf-headers.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  bpftools,
+  kernel,
+  runCommand,
+}:
+
+# BTF is architecture-independent, so the extraction can run on the build
+# machine even when the kernel targets another architecture.
+runCommand "linux-${kernel.version}-ebpf-headers"
+  {
+    nativeBuildInputs = [ bpftools ];
+
+    passthru = {
+      inherit kernel;
+    };
+
+    meta = {
+      description = "vmlinux.h (kernel BTF) for BPF programs, from Linux ${kernel.version}";
+      homepage = "https://docs.kernel.org/bpf/btf.html";
+      license = lib.licenses.gpl2Only;
+      platforms = lib.platforms.linux;
+      teams = [ lib.teams.linux-kernel ];
+    };
+  }
+  ''
+    mkdir -p $out
+    bpftool btf dump file ${kernel.dev}/vmlinux format c > $out/vmlinux.h
+  ''
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index c710cc74b62b..ddbbfcd5eace 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -220,6 +220,15 @@ in
       {
         inherit callPackage;
         kernel = kernel_;
+
+        # vmlinux.h derived from this kernel's BTF, for BPF consumers such as
+        # systemd's nsresourced/mountfsd.
+        # This derivation requires CONFIG_DEBUG_INFO_BTF-built kernel (this is
+        # the case in nixpkgs), otherwise it will fail.
+        ebpf-headers = callPackage ../os-specific/linux/kernel/ebpf-headers.nix {
+          inherit kernel;
+        };
+
         inherit (kernel) stdenv; # in particular, use the same compiler by default
 
         # to help determine module compatibility
