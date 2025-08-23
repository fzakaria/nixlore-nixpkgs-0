From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxHeaders: patch for sysinfo redefinition under musl
Date: Sat, 23 Aug 2025 15:23:24 +0000
Message-ID: <436218.patch.07c9bf571e79@nixpkgs.nixlore.dev>
In-Reply-To: <436218@nixpkgs.nixlore.dev>
References: <436218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436218/commits/07c9bf571e79b14cc54527fda8c8ec67667ec7d8
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...specific-inclusion-of-sysinfo.h-in-kernel.h.patch | 12 ++++++++++++
 pkgs/os-specific/linux/kernel-headers/default.nix    |  3 +++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel-headers/1-4-glibc-specific-inclusion-of-sysinfo.h-in-kernel.h.patch

diff --git a/pkgs/os-specific/linux/kernel-headers/1-4-glibc-specific-inclusion-of-sysinfo.h-in-kernel.h.patch b/pkgs/os-specific/linux/kernel-headers/1-4-glibc-specific-inclusion-of-sysinfo.h-in-kernel.h.patch
new file mode 100644
index 000000000000..e3448369e1e9
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel-headers/1-4-glibc-specific-inclusion-of-sysinfo.h-in-kernel.h.patch
@@ -0,0 +1,12 @@
+--- a/include/uapi/linux/kernel.h
++++ b/include/uapi/linux/kernel.h
+@@ -1,7 +1,9 @@
+ #ifndef _UAPI_LINUX_KERNEL_H
+ #define _UAPI_LINUX_KERNEL_H
+ 
++#ifdef __GLIBC__
+ #include <linux/sysinfo.h>
++#endif
+ #include <linux/const.h>
+ 
+ #endif /* _UAPI_LINUX_KERNEL_H */
diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 0b36cdcbcedf..1585d119a484 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -162,6 +162,9 @@ in
       };
       patches = [
         ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
+
+        # As used by Void, Alpine to fix musl "struct sysinfo" redefinition issues
+        ./1-4-glibc-specific-inclusion-of-sysinfo.h-in-kernel.h.patch
       ];
     };
 }
