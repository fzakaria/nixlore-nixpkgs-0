From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: fix builds broken by glibc 2.43 C23 const-preserving macros
Date: Tue, 24 Mar 2026 03:54:08 +0000
Message-ID: <502924.patch.9eb03bd6fcf9@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924/commits/9eb03bd6fcf929bb87cfa04095ee48a8ccf01abc
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc 2.43 introduces C23 const-preserving macros for strchr, strstr,
memchr and similar functions. Combined with GCC 15's -Werror defaults,
several packages fail to build.

- libfaketime: add -Wno-error=discarded-qualifiers
- libtpms: add -Wno-error=discarded-qualifiers
- krb5: add -Wno-error=discarded-qualifiers
- dtc: add -Wno-error=discarded-qualifiers
- librist: add -Wno-error=discarded-qualifiers
- elfutils: add -Wno-error=discarded-qualifiers
- grub: add -Wno-error=discarded-qualifiers
- bpftools: add -Wno-error=discarded-qualifiers
- pipewire: add -Wno-error=discarded-qualifiers
- sane-backends: backport upstream patches removing unnecessary
  (const char *) casts from strchr calls
- ldb: backport upstream samba commit 04e0fb9b2d fixing
  memset_explicit arg count (C23 memset_explicit takes 3 args, not 4)
---
 pkgs/applications/graphics/sane/backends/default.nix |  9 +++++++++
 pkgs/by-name/bp/bpftools/package.nix                 |  3 +++
 pkgs/by-name/dt/dtc/package.nix                      |  2 ++
 pkgs/by-name/el/elfutils/package.nix                 |  3 +++
 pkgs/by-name/kr/krb5/package.nix                     |  4 +++-
 pkgs/by-name/ld/ldb/package.nix                      | 11 +++++++++++
 pkgs/by-name/li/librist/package.nix                  |  3 +++
 pkgs/by-name/li/libtpms/package.nix                  |  2 ++
 pkgs/by-name/pi/pipewire/package.nix                 |  3 +++
 pkgs/tools/misc/grub/default.nix                     |  3 +++
 10 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 02dd36e23d7e..67f36600768e 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -66,6 +66,15 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-9KKTr7p1vCgvGr6hFY83K5gbL7Ilm4Uzc86JIxv+ahI=";
       revert = true;
     })
+    # Fix gphoto2 backend build with glibc 2.43 C23 const-preserving strchr
+    (fetchpatch {
+      url = "https://gitlab.com/sane-project/backends/-/commit/d04d17b456d9847021b6df6eb08a3419a75172cf.patch";
+      hash = "sha256-4iAzwA+uh8W+xSpUkZgvShQ71kq/OVJ26pKsD1NwiXs=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.com/sane-project/backends/-/commit/ebd4d82bd7a6b8c57870dbfb492e4c186cf584d8.patch";
+      hash = "sha256-vHtv+OMA0f9JR1ReshTg8IOgcZf7cnV7chitRBBCAg4=";
+    })
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index a4a84f56055e..d3ca870747ab 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = true;
 
+  # glibc 2.43 C23 const-preserving strchr/strstr macros
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   patches = [
     # fix unknown type name '__vector128' on powerpc64*
     # https://www.spinics.net/lists/bpf/msg28613.html
diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
index ae581df6a81c..ce7aeddb576d 100644
--- a/pkgs/by-name/dt/dtc/package.nix
+++ b/pkgs/by-name/dt/dtc/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Required for installation of Python library and is innocuous otherwise.
   env.DESTDIR = "/";
+  # glibc 2.43 C23 const-preserving strchr/strstr macros
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
 
   mesonAutoFeatures = "auto";
   mesonFlags = [
diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index 10d00afecf70..5e2fa9610c2a 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -115,6 +115,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedNativeBuildInputs = [ setupDebugInfoDirs ];
 
+  # glibc 2.43 C23 const-preserving strchr/strstr macros
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   hardeningDisable = [ "strictflexarrays3" ];
 
   configureFlags = [
diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 0b504c6dc8a6..055380fc3f0c 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -69,7 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
     #     void foo();
     #
     # declaration.
-    NIX_CFLAGS_COMPILE = "-std=gnu17" + lib.optionalString stdenv.hostPlatform.isStatic " -fcommon";
+    NIX_CFLAGS_COMPILE =
+      "-std=gnu17 -Wno-error=discarded-qualifiers"
+      + lib.optionalString stdenv.hostPlatform.isStatic " -fcommon";
   };
 
   configureFlags = [
diff --git a/pkgs/by-name/ld/ldb/package.nix b/pkgs/by-name/ld/ldb/package.nix
index 04d9e7d645bd..42edbccf20f3 100644
--- a/pkgs/by-name/ld/ldb/package.nix
+++ b/pkgs/by-name/ld/ldb/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   python3,
   pkg-config,
   readline,
@@ -55,6 +56,16 @@ stdenv.mkDerivation (finalAttrs: {
     libxcrypt
   ];
 
+  patches = [
+    # Fix rep_memset_s calling C23 memset_explicit with wrong arg count (4 instead of 3).
+    # Upstream samba commit 04e0fb9b2d; later reworked more broadly in ef08be24e9 and 3e81b73a05
+    # which replace memset_s with memset_explicit entirely, but those don't apply to ldb 2.9.2.
+    (fetchpatch {
+      url = "https://gitlab.com/samba-team/samba/-/commit/04e0fb9b2d1d87516f1331096c78e8355b4fa9f3.patch";
+      hash = "sha256-sBqtVwGBXseCAMlv3QaiSYQmOw7H4cAJwc0Ey5yD6Os=";
+    })
+  ];
+
   # otherwise the configure script fails with
   # PYTHONHASHSEED=1 missing! Don't use waf directly, use ./configure and make!
   preConfigure = ''
diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 606b5f6a5acb..21d163f974d5 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  # glibc 2.43 C23 const-preserving strchr/strstr macros
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   buildInputs = [
     cjson
     cmocka
diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
index f658b8d23f6c..270dd8e037f1 100644
--- a/pkgs/by-name/li/libtpms/package.nix
+++ b/pkgs/by-name/li/libtpms/package.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "strictflexarrays3" ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index e6e0d575e300..e05db1122ae0 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -91,6 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "pipewire";
   version = "1.6.2";
 
+  # glibc 2.43 C23 const-preserving strchr/strstr macros
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   outputs = [
     "out"
     "jack"
diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
index 35acf233f794..ee8705fccc4e 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -625,6 +625,9 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  # glibc 2.43 C23 const-preserving strchr/strstr macros
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   hardeningDisable = [ "all" ];
 
   separateDebugInfo = !xenSupport;
