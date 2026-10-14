From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {net,free}bsd.compat: claim the hosts each one supports
Date: Wed, 14 Oct 2026 02:03:09 +0000
Message-ID: <573846.patch.7e25ec894a6f@nixpkgs.nixlore.dev>
In-Reply-To: <573846@nixpkgs.nixlore.dev>
References: <573846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573846/commits/7e25ec894a6f3736b94892b3aa34ed9ad268f8b1
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The BSD package sets' `compat` is only needed when the host platform is
not their own BSD. `compat` exists so the BSD's build tools can run
elsewhere, and thereby cross compile to that BSD. On the BSD itself it
doesn't make sense, and isn't needed either.

`compatIfNeeded` is used to depend on it only if needed, but if one does
so anyway, it should fail at eval time, rather than trying to build
`compat` and failing then. Do this in `meta.platforms`.

NetBSD's `compat` said nothing in `meta`, so it could still be asked for
on a NetBSD host, where it fails deep in the build. Claim every Unix but
NetBSD; Hydra already builds it on Darwin as well as Linux.

FreeBSD's was restricted to Linux, but it carries the include shims for
both hosts FreeBSD's `tools/build/cross-build` supports, Linux and macOS
(`cross-build/include/{linux,darwin}`), so claim both.

OpenBSD's headers are glibc shims; e.g. `<sys/types.h>` includes
`<sys/sysmacros.h>`, which macOS lacks. So it stays Linux-only.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix | 8 +++++---
 pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix  | 5 +++++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
index ce0e5a7c5918..6a23150dd323 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
@@ -221,9 +221,11 @@ mkDerivation {
   '';
 
   # Compat is for making other platforms look like FreeBSD (e.g. to
-  # build build-time dependencies for building FreeBSD packages). It is
-  # not needed when building for FreeBSD.
-  meta.platforms = lib.platforms.linux;
+  # build build-time dependencies for building FreeBSD packages). On FreeBSD
+  # it doesn't make sense, and isn't needed either: see `compatIsNeeded`.
+  # Upstream's `tools/build/cross-build` supports Linux and macOS hosts, which
+  # the include shims above cover.
+  meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;
 
   alwaysKeepStatic = true;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
index c211ca0112b7..e150f4ea4446 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
@@ -134,6 +134,11 @@ mkDerivation (
         --subst-var-by includedir "$dev/include" \
         --subst-var-by version ${version}
     '';
+    # `compat` on NetBSD doesn't make sense, and isn't needed either: there is
+    # nothing to be compatible with, which is why the scope only pulls it in via
+    # `compatIfNeeded`.
+    meta.platforms = lib.subtractLists lib.platforms.netbsd lib.platforms.unix;
+
     extraPaths = [
       "common"
       "include"
