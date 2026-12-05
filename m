From: "Hex Lindqvist" <hex@freenixos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsof: fix FreeBSD cross build
Date: Sat, 05 Dec 2026 17:16:19 +0000
Message-ID: <598030.patch.67f414a60b07@nixpkgs.nixlore.dev>
In-Reply-To: <598030@nixpkgs.nixlore.dev>
References: <598030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598030/commits/67f414a60b074dc3ba7368dfbce84288d4588ef5
X-GitHub-Login: HexLindqvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure takes the FreeBSD release from uname unless LSOF_VSTR is set.
A cross build runs that script on Linux, so pass freebsd.versionData.release.

FreeBSD 15's sysctl.h, included under _KERNEL for sysctl_ctx_list, hides
the libc prototypes. Restore sysctl, sysctlbyname, and sysctlnametomib.

Tested by cross-building from x86_64-linux to x86_64-freebsd (15.0-RELEASE).

Assisted-by: Cursor Grok 4.7
---
 .../ls/lsof/freebsd-15-sysctl-prototypes.patch      | 13 +++++++++++++
 pkgs/by-name/ls/lsof/package.nix                    |  4 +++-
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ls/lsof/freebsd-15-sysctl-prototypes.patch

diff --git a/pkgs/by-name/ls/lsof/freebsd-15-sysctl-prototypes.patch b/pkgs/by-name/ls/lsof/freebsd-15-sysctl-prototypes.patch
new file mode 100644
index 000000000000..5b2d86696315
--- /dev/null
+++ b/pkgs/by-name/ls/lsof/freebsd-15-sysctl-prototypes.patch
@@ -0,0 +1,13 @@
+--- a/lib/dialects/freebsd/dlsof.h
++++ b/lib/dialects/freebsd/dlsof.h
+@@ -173,6 +173,10 @@
+ #        define _KERNEL
+ #        include <sys/sysctl.h>
+ #        undef _KERNEL
++/* the kernel-mode include above hides the userland prototypes */
++int sysctl(const int *, unsigned int, void *, size_t *, const void *, size_t);
++int sysctlbyname(const char *, void *, size_t *, const void *, size_t);
++int sysctlnametomib(const char *, int *, size_t *);
+ #    endif
+ #    include <rpc/rpc.h>
+ #    include <rpc/pmap_prot.h>
diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
index 4b8ceba00301..70e808128f3b 100644
--- a/pkgs/by-name/ls/lsof/package.nix
+++ b/pkgs/by-name/ls/lsof/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-o95osjMQvpOVx2b0lCXVp61x2GHQV+HW1iaamVhevng=";
   };
 
+  patches = [ ./freebsd-15-sysctl-prototypes.patch ];
+
   postPatch = ''
     patchShebangs --build lib/dialects/*/Mksrc
     # Do not re-build version.h in every 'make' to allow nuke-refs below.
@@ -54,7 +56,7 @@ stdenv.mkDerivation rec {
     let
       genericFlags = "LSOF_CC=$CC LSOF_AR=\"$AR cr\" LSOF_RANLIB=$RANLIB";
       linuxFlags = lib.optionalString stdenv.hostPlatform.isLinux "LINUX_CONF_CC=$CC_FOR_BUILD";
-      freebsdFlags = lib.optionalString stdenv.hostPlatform.isFreeBSD "FREEBSD_SYS=${freebsd.sys.src}/sys";
+      freebsdFlags = lib.optionalString stdenv.hostPlatform.isFreeBSD "FREEBSD_SYS=${freebsd.sys.src}/sys LSOF_VSTR=${freebsd.versionData.release}";
     in
     "${genericFlags} ${linuxFlags} ${freebsdFlags} ./Configure -n ${dialect}";
 
