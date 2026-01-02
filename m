From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] linux/common-config: Enable `ARM64_PMEM`
Date: Fri, 02 Jan 2026 15:13:09 +0000
Message-ID: <476256.patch.f93b74e538d3@nixpkgs.nixlore.dev>
In-Reply-To: <476256@nixpkgs.nixlore.dev>
References: <476256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476256/commits/f93b74e538d3855fdf38f30d58ec6280f448e00e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature, while not enabled by default by the Linux defconfig, is
required for usage of mainline kernels in the NVidia Jetson boards.

It appears to have no adverse effects, since its availability is
detected at runtime, so it's fine to have enabled on all aarch64
platforms.

Other distros have this enabled by default as well:
- Debian: https://salsa.debian.org/kernel-team/linux/-/blob/debian/latest/debian/config/arm64/config#L36
- Ubuntu: https://git.launchpad.net/~ubuntu-kernel/ubuntu/+source/linux/+git/noble/tree/debian.master/config/annotations#n1657
- Fedora: https://src.fedoraproject.org/rpms/kernel/blob/rawhide/f/kernel-aarch64-fedora.config#_497

This is also, from what I can tell, the only blocker to being able to
use NixOS on an NVidia Jetson, since they support UEFI just fine, and
the out-of-tree modules can easily be packaged in nixos-hardware.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index c4f1181c64cd..77e1511fac6b 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1351,6 +1351,8 @@ let
         X86_PLATFORM_DRIVERS_DELL = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "5.12" yes);
         X86_PLATFORM_DRIVERS_HP = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "6.1" yes);
 
+        ARM64_PMEM = lib.mkIf stdenv.hostPlatform.isAarch64 yes;
+
         LIRC = yes;
 
         SCHED_CORE = whenAtLeast "5.14" yes;
