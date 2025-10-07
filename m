From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audit: disable asan test for auparse
Date: Tue, 07 Oct 2025 18:39:02 +0000
Message-ID: <449606.patch.e6ce9a4fca23@nixpkgs.nixlore.dev>
In-Reply-To: <449606@nixpkgs.nixlore.dev>
References: <449606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449606/commits/e6ce9a4fca239fccabaa89b8c50791017cd82ac1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix               |  5 +++++
 .../au/audit/test-auparse-without-asan.patch    | 17 +++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/au/audit/test-auparse-without-asan.patch

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 215cda4ba459..e588139eea5f 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NX0TWA+LtcZgbM9aQfokWv2rGNAAb3ksGqAH8URAkYM=";
   };
 
+  patches = [
+    # builds with pie+asan on a hardened linux kernel fail for some reason, so don't test asan
+    ./test-auparse-without-asan.patch
+  ];
+
   postPatch = ''
     substituteInPlace bindings/swig/src/auditswig.i \
       --replace-fail "/usr/include/linux/audit.h" \
diff --git a/pkgs/by-name/au/audit/test-auparse-without-asan.patch b/pkgs/by-name/au/audit/test-auparse-without-asan.patch
new file mode 100644
index 000000000000..236bc1711942
--- /dev/null
+++ b/pkgs/by-name/au/audit/test-auparse-without-asan.patch
@@ -0,0 +1,17 @@
+diff --git a/auparse/test/Makefile.am b/auparse/test/Makefile.am
+index f8fd453f..2079f6cc 100644
+--- a/auparse/test/Makefile.am
++++ b/auparse/test/Makefile.am
+@@ -32,12 +32,7 @@ DISTCLEANFILES = $(CLEANFILES)
+ AM_CPPFLAGS = -I${top_srcdir}/auparse -I${top_srcdir}/lib -I${top_srcdir}/common \
+ 	-I${top_srcdir}/src
+ 
+-if HAVE_ASAN
+-AM_CFLAGS = -D_GNU_SOURCE -Wno-pointer-sign ${WFLAGS} ${ASAN_FLAGS}
+-AM_LDFLAGS = ${ASAN_FLAGS}
+-else
+ AM_CFLAGS = -D_GNU_SOURCE -Wno-pointer-sign ${WFLAGS}
+-endif
+ 
+ if BUILD_STATIC
+ STATIC_LINK = -static
