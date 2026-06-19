From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: fix-build on musl
Date: Fri, 19 Jun 2026 21:56:55 +0000
Message-ID: <533444.patch.a74fabfdf0ca@nixpkgs.nixlore.dev>
In-Reply-To: <533444@nixpkgs.nixlore.dev>
References: <533444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533444/commits/a74fabfdf0caaa4d64eaf341599905998af092c0
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-mozilla-mach/default.nix            |  9 +++++
 ...ox-146-musl-linux-sys-prctl-conflict.patch | 14 ++++++++
 .../firefox-148-mach-clobber.patch            | 11 ++++++
 .../firefox-148-webrtc-missing-includes.patch | 10 ++++++
 .../firefox-152-missing-cstdint-include.patch | 10 ++++++
 .../build-mozilla-mach/mallinfo.patch         | 34 +++++++++++++++++++
 .../build-mozilla-mach/rust-lto-thin.patch    | 12 +++++++
 .../single-threaded-header.patch              | 12 +++++++
 8 files changed, 112 insertions(+)
 create mode 100644 pkgs/build-support/build-mozilla-mach/firefox-146-musl-linux-sys-prctl-conflict.patch
 create mode 100644 pkgs/build-support/build-mozilla-mach/firefox-148-mach-clobber.patch
 create mode 100644 pkgs/build-support/build-mozilla-mach/firefox-148-webrtc-missing-includes.patch
 create mode 100644 pkgs/build-support/build-mozilla-mach/firefox-152-missing-cstdint-include.patch
 create mode 100644 pkgs/build-support/build-mozilla-mach/mallinfo.patch
 create mode 100644 pkgs/build-support/build-mozilla-mach/rust-lto-thin.patch
 create mode 100644 pkgs/build-support/build-mozilla-mach/single-threaded-header.patch

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 67312aa0e186..5c616c63ddc4 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -340,6 +340,15 @@ buildStdenv.mkDerivation {
       # https://bugzilla.mozilla.org/show_bug.cgi?id=1985509
       ./140-bindgen-string-view.patch
     ]
+    ++ lib.optionals (stdenv.hostPlatform.isMusl) [
+      ./firefox-146-musl-linux-sys-prctl-conflict.patch
+      ./firefox-148-mach-clobber.patch
+      ./firefox-148-webrtc-missing-includes.patch
+      ./firefox-152-missing-cstdint-include.patch
+      ./mallinfo.patch
+      ./rust-lto-thin.patch
+      ./single-threaded-header.patch
+    ]
     ++ extraPatches;
 
   postPatch = ''
diff --git a/pkgs/build-support/build-mozilla-mach/firefox-146-musl-linux-sys-prctl-conflict.patch b/pkgs/build-support/build-mozilla-mach/firefox-146-musl-linux-sys-prctl-conflict.patch
new file mode 100644
index 000000000000..94a4f5bdd45c
--- /dev/null
+++ b/pkgs/build-support/build-mozilla-mach/firefox-146-musl-linux-sys-prctl-conflict.patch
@@ -0,0 +1,14 @@
+Including linux/prrctl.h and sys/prctl.h with musl results in the redifinition
+of `struct prctl_mm_map`.
+--- a/third_party/libwebrtc/rtc_base/platform_thread_types.cc
++++ b/third_party/libwebrtc/rtc_base/platform_thread_types.cc
+@@ -12,7 +12,9 @@
+ 
+ // IWYU pragma: begin_keep
+ #if defined(WEBRTC_LINUX)
++#if defined(__GLIBC__)
+ #include <linux/prctl.h>
++#endif
+ #include <sys/prctl.h>
+ #include <sys/syscall.h>
+ 
diff --git a/pkgs/build-support/build-mozilla-mach/firefox-148-mach-clobber.patch b/pkgs/build-support/build-mozilla-mach/firefox-148-mach-clobber.patch
new file mode 100644
index 000000000000..d7b0a42b679a
--- /dev/null
+++ b/pkgs/build-support/build-mozilla-mach/firefox-148-mach-clobber.patch
@@ -0,0 +1,11 @@
+--- a/python/mozbuild/mozbuild/action/dump_env.py
++++ b/python/mozbuild/mozbuild/action/dump_env.py
+@@ -8,7 +8,7 @@
+ import os
+ import sys
+ 
+-sys.path.append(os.path.join(os.path.dirname(__file__), ".."))
++sys.path.append(os.path.join(os.path.dirname(__file__), "../../../../testing/mozbase/mozshellutil"))
+ 
+ from mozshellutil import quote
+ 
diff --git a/pkgs/build-support/build-mozilla-mach/firefox-148-webrtc-missing-includes.patch b/pkgs/build-support/build-mozilla-mach/firefox-148-webrtc-missing-includes.patch
new file mode 100644
index 000000000000..1633223c2302
--- /dev/null
+++ b/pkgs/build-support/build-mozilla-mach/firefox-148-webrtc-missing-includes.patch
@@ -0,0 +1,10 @@
+--- a/dom/media/webrtc/libwebrtc_overrides/call/call_basic_stats.h
++++ b/dom/media/webrtc/libwebrtc_overrides/call/call_basic_stats.h
+@@ -7,6 +7,7 @@
+ #ifndef DOM_MEDIA_WEBRTC_LIBWEBRTCOVERRIDES_CALL_CALL_BASIC_STATS_H_
+ #define DOM_MEDIA_WEBRTC_LIBWEBRTCOVERRIDES_CALL_CALL_BASIC_STATS_H_
+ 
++#include <cstdint>
+ #include <optional>
+ #include <string>
+ 
diff --git a/pkgs/build-support/build-mozilla-mach/firefox-152-missing-cstdint-include.patch b/pkgs/build-support/build-mozilla-mach/firefox-152-missing-cstdint-include.patch
new file mode 100644
index 000000000000..7f06eb7c5ccc
--- /dev/null
+++ b/pkgs/build-support/build-mozilla-mach/firefox-152-missing-cstdint-include.patch
@@ -0,0 +1,10 @@
+--- a/dom/media/webaudio/blink/DenormalDisabler.h
++++ b/dom/media/webaudio/blink/DenormalDisabler.h
+@@ -29,6 +29,7 @@
+ 
+ #include <cmath>
+ #include <cstring>
++#include <cstdint>
+ 
+ namespace WebCore {
+ 
diff --git a/pkgs/build-support/build-mozilla-mach/mallinfo.patch b/pkgs/build-support/build-mozilla-mach/mallinfo.patch
new file mode 100644
index 000000000000..0d704301f39f
--- /dev/null
+++ b/pkgs/build-support/build-mozilla-mach/mallinfo.patch
@@ -0,0 +1,34 @@
+--- a/xpcom/base/nsMemoryReporterManager.cpp	2019-03-19 17:12:20.844810044 +0100
++++ b/xpcom/base/nsMemoryReporterManager.cpp	2019-03-19 17:13:32.505133615 +0100
+@@ -123,6 +123,7 @@
+   return GetProcSelfSmapsPrivate(aN);
+ }
+ 
++#ifdef __GLIBC__
+ #  ifdef HAVE_MALLINFO
+ #    define HAVE_SYSTEM_HEAP_REPORTER 1
+ static MOZ_MUST_USE nsresult SystemHeapSize(int64_t* aSizeOut) {
+@@ -142,6 +143,7 @@
+   return NS_OK;
+ }
+ #  endif
++#endif // __GLIBC__
+ 
+ #elif defined(__DragonFly__) || defined(__FreeBSD__) || defined(__NetBSD__) || \
+     defined(__OpenBSD__) || defined(__FreeBSD_kernel__)
+@@ -642,6 +644,7 @@
+   return NS_OK;
+ }
+ 
++#ifdef __GLIBC__
+ #  define HAVE_SYSTEM_HEAP_REPORTER 1
+ // Windows can have multiple separate heaps. During testing there were multiple
+ // heaps present but the non-default ones had sizes no more than a few 10s of
+@@ -698,6 +701,7 @@
+   *aSizeOut = heapsSize;
+   return NS_OK;
+ }
++#endif // __GLIBC__
+ 
+ struct SegmentKind {
+   DWORD mState;
diff --git a/pkgs/build-support/build-mozilla-mach/rust-lto-thin.patch b/pkgs/build-support/build-mozilla-mach/rust-lto-thin.patch
new file mode 100644
index 000000000000..788fceab39f5
--- /dev/null
+++ b/pkgs/build-support/build-mozilla-mach/rust-lto-thin.patch
@@ -0,0 +1,12 @@
+set rust crate lto to thin to not use fatlto for gkrust which fails sometimes
+--- a/config/makefiles/rust.mk
++++ b/config/makefiles/rust.mk
+@@ -92,7 +92,7 @@
+ # Never enable when coverage is enabled to work around https://github.com/rust-lang/rust/issues/90045.
+ ifndef MOZ_CODE_COVERAGE
+ ifeq (,$(findstring gkrust_gtest,$(RUST_LIBRARY_FILE)))
+-cargo_rustc_flags += -Clto$(if $(filter full,$(MOZ_LTO_RUST_CROSS)),=fat)
++cargo_rustc_flags += -Clto=thin
+ endif
+ # We need -Cembed-bitcode=yes for all crates when using -Clto.
+ RUSTFLAGS += -Cembed-bitcode=yes
diff --git a/pkgs/build-support/build-mozilla-mach/single-threaded-header.patch b/pkgs/build-support/build-mozilla-mach/single-threaded-header.patch
new file mode 100644
index 000000000000..ca549a3d8fe7
--- /dev/null
+++ b/pkgs/build-support/build-mozilla-mach/single-threaded-header.patch
@@ -0,0 +1,12 @@
+diff --git a/config/system-headers.mozbuild b/config/system-headers.mozbuild
+index 361455ba5c..81f60c5973 100644
+--- a/config/system-headers.mozbuild
++++ b/config/system-headers.mozbuild
+@@ -857,7 +857,6 @@ system_headers = [
+     "sys/shm.h",
+     "sys/siginfo.h",
+     "sys/signal.h",
+-    "sys/single_threaded.h",
+     "sys/socket.h",
+     "sys/sockio.h",
+     "sys/sparc/frame.h",
