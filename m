From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neuropil: init at 1.0.2
Date: Tue, 21 Jul 2026 07:00:40 +0000
Message-ID: <544086.patch.32df84fb775e@nixpkgs.nixlore.dev>
In-Reply-To: <544086@nixpkgs.nixlore.dev>
References: <544086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544086/commits/32df84fb775ede38c033e90ff50207ee5738c215
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken and adapted from:
https://gitlab.com/pi-lar/neuropil/-/blob/85223b0ddccfcd492075d2368e761a6fb27f9d5f/scripts/nix/neuropil.nix

Assisted-by: DeepSeek V4 Flash Free, which figured out the non-breaking
spaces fix and how to use the system qcbor over the vendored one
---
 .../0001-Add-stdio-in-np_skiplist.patch       |  20 +++
 ...Remove-duplicate-QCBOR_Int64ToUInt16.patch |  28 ++++
 .../neuropil/0003-Disable-vendord-qcbor.patch |  19 +++
 pkgs/by-name/ne/neuropil/package.nix          | 145 ++++++++++++++++++
 pkgs/by-name/qc/qcbor/package.nix             |   5 +-
 5 files changed, 214 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ne/neuropil/0001-Add-stdio-in-np_skiplist.patch
 create mode 100644 pkgs/by-name/ne/neuropil/0002-Remove-duplicate-QCBOR_Int64ToUInt16.patch
 create mode 100644 pkgs/by-name/ne/neuropil/0003-Disable-vendord-qcbor.patch
 create mode 100644 pkgs/by-name/ne/neuropil/package.nix

diff --git a/pkgs/by-name/ne/neuropil/0001-Add-stdio-in-np_skiplist.patch b/pkgs/by-name/ne/neuropil/0001-Add-stdio-in-np_skiplist.patch
new file mode 100644
index 000000000000..e5b1e15769fe
--- /dev/null
+++ b/pkgs/by-name/ne/neuropil/0001-Add-stdio-in-np_skiplist.patch
@@ -0,0 +1,20 @@
+else the build fails with error: ‘stdout’ undeclared
+---
+ src/util/np_skiplist.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/util/np_skiplist.c b/src/util/np_skiplist.c
+index c52b9f39..2d7a08ed 100644
+--- a/src/util/np_skiplist.c
++++ b/src/util/np_skiplist.c
+@@ -9,6 +9,7 @@
+ // been compared
+ 
+ #include "util/np_skiplist.h"
++#include <stdio.h>
+ 
+ /**
+  * Implementation of a skip list
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/ne/neuropil/0002-Remove-duplicate-QCBOR_Int64ToUInt16.patch b/pkgs/by-name/ne/neuropil/0002-Remove-duplicate-QCBOR_Int64ToUInt16.patch
new file mode 100644
index 000000000000..3729f10df6f7
--- /dev/null
+++ b/pkgs/by-name/ne/neuropil/0002-Remove-duplicate-QCBOR_Int64ToUInt16.patch
@@ -0,0 +1,28 @@
+Since it's already defined when building with system qcbor.
+---
+ src/util/s11n_impl/np_serialize_qcbor.c | 9 ---------
+ 1 file changed, 9 deletions(-)
+
+diff --git a/src/util/s11n_impl/np_serialize_qcbor.c b/src/util/s11n_impl/np_serialize_qcbor.c
+index 903554d8..1f8863d1 100644
+--- a/src/util/s11n_impl/np_serialize_qcbor.c
++++ b/src/util/s11n_impl/np_serialize_qcbor.c
+@@ -37,15 +37,6 @@ static void AppendCBORHeadWithSize(QCBOREncodeContext *me,
+   UsefulOutBuf_AppendUsefulBuf(&(me->OutBuf), EncodedHead);
+ }
+ 
+-static inline int QCBOR_Int64ToUInt16(int64_t src, uint16_t *dest) {
+-  if (src > UINT16_MAX || src < 0) {
+-    return -1;
+-  } else {
+-    *dest = (uint16_t)src;
+-  }
+-  return 0;
+-}
+-
+ uint8_t __np_tree_serialize_read_type_dhkey(QCBORDecodeContext *qcbor_ctx,
+                                             np_treeval_t       *target) {
+ 
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/ne/neuropil/0003-Disable-vendord-qcbor.patch b/pkgs/by-name/ne/neuropil/0003-Disable-vendord-qcbor.patch
new file mode 100644
index 000000000000..2f9c95e17950
--- /dev/null
+++ b/pkgs/by-name/ne/neuropil/0003-Disable-vendord-qcbor.patch
@@ -0,0 +1,19 @@
+---
+ SConstruct | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/SConstruct b/SConstruct
+index b95491cc..962ab7f1 100755
+--- a/SConstruct
++++ b/SConstruct
+@@ -225,7 +225,6 @@ default_env.Append(
+         os.path.join(project_root_path, "include"),
+         os.path.join(project_root_path, "framework"),
+         os.path.join(project_root_path, "ext_tools"),
+-        os.path.join(project_root_path, "ext_tools", "qcbor", "inc"),
+         os.path.join(project_root_path, "build", "ext_tools", "libsodium", "include"),
+     ]
+ )
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/ne/neuropil/package.nix b/pkgs/by-name/ne/neuropil/package.nix
new file mode 100644
index 000000000000..dae2cc864fb9
--- /dev/null
+++ b/pkgs/by-name/ne/neuropil/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  nix-update-script,
+
+  # build-time
+  fixDarwinDylibNames,
+  git,
+  python3,
+  scons,
+
+  # run-time
+  criterion,
+  libsodium,
+  msgpack-cmp,
+  ncurses,
+  parson,
+  sqlite,
+  qcbor,
+
+  withDebug ? true,
+  withSystemMsgpackCmp ? true,
+  withSystemQcbor ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neuropil";
+  version = "1.0.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    owner = "pi-lar";
+    repo = "neuropil";
+    tag = "neuropil_${finalAttrs.version}";
+    hash = "sha256-NQU3dL/4ftV730i9snW+K9wdnRsirYnOgHw6F5VuR7w=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    ./0001-Add-stdio-in-np_skiplist.patch
+  ]
+  ++ lib.optionals withSystemQcbor [
+    ./0002-Remove-duplicate-QCBOR_Int64ToUInt16.patch
+    ./0003-Disable-vendord-qcbor.patch
+  ];
+
+  postPatch = ''
+    # Replace non-breaking spaces with standard spaces across all C files,
+    # else the build fails
+    find . \
+      -name '*.c' \
+      -exec sed -i 's#\xc2\xa0# #g' {} +
+  '';
+
+  nativeBuildInputs = [
+    git
+    scons
+    finalAttrs.passthru.customPython
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+
+  buildInputs = [
+    criterion
+    libsodium
+    ncurses
+    parson
+    sqlite
+  ]
+  ++ lib.optional withSystemMsgpackCmp msgpack-cmp
+  ++ lib.optional withSystemQcbor qcbor;
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      "-Wno-implicit-function-declaration"
+      "-Wno-incompatible-pointer-types"
+      "-Wno-unused-variable"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-Wno-unused-parameter"
+    ]
+  );
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir build
+    scons -C build -f ../SConstruct
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{include,lib,bin}
+    cp -r include/neuropil* $out/include
+    cp -r build/neuropil/lib/* $out/lib
+    cp -r build/neuropil/bin/* $out/bin
+
+    runHook postInstall
+  '';
+
+  dontStrip = withDebug;
+
+  passthru.updateScript = nix-update-script { };
+  passthru.customPython = python3.withPackages (p: [
+    p.requests
+  ]);
+
+  meta = {
+    description = "Secure & distributed M2M cybersecurity mesh";
+    # https://pi-lar.gitlab.io/neuropil/intro.html#introduction
+    longDescription = ''
+      Neuropil is a small c-library which by default adds two layers of
+      encryption to communication channels.
+
+      It allows you to address identities (a device, an application, a service
+      or a person) worldwide without compromise for privacy or security
+      requirements.
+
+      The project embraces modern concepts like named-data networks,
+      self-sovereign identities, zero trust architectures and attributes based
+      access control to increase the cybersecurity level of its users beyond
+      the current state-of-technology.
+
+      In effect its users will benefit from the new way of secure, scalable and
+      souvereign data integration to easily comply with legal, organizational,
+      operational and compliance regulations and requirements.
+    '';
+    homepage = "https://gitlab.com/pi-lar/neuropil";
+    platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
+    license = with lib.licenses; [
+      osl3
+      # src/ext_tools
+      bsd2
+      gpl2Plus
+      x11
+    ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/qc/qcbor/package.nix b/pkgs/by-name/qc/qcbor/package.nix
index 618c5ddd6c6e..f08ee12b953e 100644
--- a/pkgs/by-name/qc/qcbor/package.nix
+++ b/pkgs/by-name/qc/qcbor/package.nix
@@ -5,7 +5,7 @@
   cmake,
   nix-update-script,
 
-  disableFeatures ? true,
+  disableFeatures ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "QCBOR_DISABLE_INDEFINITE_LENGTH_STRINGS" disableFeatures)
     (lib.cmakeBool "QCBOR_DISABLE_INDEFINITE_LENGTH_ARRAYS" disableFeatures)
     (lib.cmakeBool "QCBOR_DISABLE_PREFERRED_FLOAT" disableFeatures)
-    (lib.cmakeFeature "BUILD_QCBOR_TEST" "APP")
+    (lib.cmakeFeature "BUILD_QCBOR_TEST" (if finalAttrs.doCheck then "APP" else "OFF"))
   ];
 
   doCheck = true;
@@ -42,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "CBOR encoder/decoder";
     homepage = "https://github.com/laurencelundblade/QCBOR";
     changelog = "https://github.com/laurencelundblade/QCBOR/releases/tag/${finalAttrs.src.tag}";
-    mainProgram = "qcbor";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ eljamm ];
