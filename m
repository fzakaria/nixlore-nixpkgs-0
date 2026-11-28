From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libfuse-t: init at 1.2.9
Date: Sat, 28 Nov 2026 16:47:15 +0000
Message-ID: <594631.patch.0520b4ea47f6@nixpkgs.nixlore.dev>
In-Reply-To: <594631@nixpkgs.nixlore.dev>
References: <594631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594631/commits/0520b4ea47f63fcbe6d3a19e22c506213ceb8125
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Hoang <10492681+Enzime@users.noreply.github.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libfuse-t/add-install-rules.patch      | 44 ++++++++++
 pkgs/by-name/li/libfuse-t/package.nix         | 85 +++++++++++++++++++
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/li/libfuse-t/add-install-rules.patch
 create mode 100644 pkgs/by-name/li/libfuse-t/package.nix

diff --git a/pkgs/by-name/li/libfuse-t/add-install-rules.patch b/pkgs/by-name/li/libfuse-t/add-install-rules.patch
new file mode 100644
index 000000000000..12114f661de2
--- /dev/null
+++ b/pkgs/by-name/li/libfuse-t/add-install-rules.patch
@@ -0,0 +1,44 @@
+diff --git a/lib/CMakeLists.txt b/lib/CMakeLists.txt
+index db6f2ac..301d23a 100644
+--- a/lib/CMakeLists.txt
++++ b/lib/CMakeLists.txt
+@@ -38,3 +38,24 @@ target_include_directories (fuse-t PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/../include
+ target_include_directories (fuse-t-static PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/../include)
+ 
+ target_link_libraries (fuse-t LINK_PUBLIC ${LIBS})
++
++include(GNUInstallDirs)
++
++install(TARGETS fuse-t fuse-t-static
++    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
++    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
++)
++
++install(DIRECTORY ${PROJECT_SOURCE_DIR}/include/
++    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/fuse
++    FILES_MATCHING
++        PATTERN "fuse*.h"
++        PATTERN "cuse_lowlevel.h"
++        PATTERN "ulockmgr.h"
++        PATTERN "old" EXCLUDE
++)
++
++configure_file(fuse-t.pc.in fuse-t.pc @ONLY)
++install(FILES ${CMAKE_CURRENT_BINARY_DIR}/fuse-t.pc
++    DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig
++)
+diff --git a/lib/fuse-t.pc.in b/lib/fuse-t.pc.in
+new file mode 100644
+index 0000000..79516f2
+--- /dev/null
++++ b/lib/fuse-t.pc.in
+@@ -0,0 +1,9 @@
++prefix=@CMAKE_INSTALL_PREFIX@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@/fuse
++
++Name: fuse-t
++Description: Userspace FUSE implementation for macOS
++Version: @PROJECT_VERSION@
++Libs: -L${libdir} -lfuse-t
++Cflags: -I${includedir} -D_FILE_OFFSET_BITS=64
diff --git a/pkgs/by-name/li/libfuse-t/package.nix b/pkgs/by-name/li/libfuse-t/package.nix
new file mode 100644
index 000000000000..3f3fa60c2562
--- /dev/null
+++ b/pkgs/by-name/li/libfuse-t/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libiconv,
+  pkg-config,
+  fuse-t-nfssrv,
+  withNfssrv ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfuse-t";
+  version = "1.2.9";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "macos-fuse-t";
+    repo = "libfuse";
+    rev = "0daf8ea8799b82457548673fc8f2511f9b528b90";
+    hash = "sha256-2dH9OLbxXU++4j8V2RkKH5RoSf+lP6VVCUlqHWbPpzU=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    # Upstream has no install rules or pkg-config file.
+    ./add-install-rules.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'VERSION 1.0.0' 'VERSION ${finalAttrs.version}'
+
+    # Let stdenv pick the architecture instead of forcing a universal build.
+    substituteInPlace lib/CMakeLists.txt example/CMakeLists.txt \
+      --replace-fail 'set(CMAKE_OSX_ARCHITECTURES arm64;x86_64)' ""
+  ''
+  + lib.optionalString withNfssrv ''
+    substituteInPlace lib/fuse_darwin_private.h \
+      --replace-fail '"/usr/local/bin/go-nfsv4"' '"${lib.getExe fuse-t-nfssrv}"'
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ libiconv ];
+
+  # Silence `pthread_setugid_np` deprecation warnings.
+  env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
+
+  postInstall = ''
+    moveToOutput lib/libfuse-t.a "$dev"
+  '';
+
+  passthru.tests.hello = stdenv.mkDerivation {
+    name = "libfuse-t-hello";
+    inherit (finalAttrs) src;
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ finalAttrs.finalPackage ];
+    buildPhase = ''
+      $CC -o hello example/hello.c $(pkg-config --cflags --libs fuse-t)
+    '';
+    installPhase = "install -Dm755 hello -t $out/bin";
+  };
+
+  meta = {
+    description = "Library for FUSE-T, a kext-less FUSE implementation for macOS";
+    longDescription = ''
+      libfuse-t is the FUSE 2 compatible library of FUSE-T. Instead of a kernel
+      extension it serves mounts through a local NFS server, `go-nfsv4`, which
+      is distributed separately under an unfree license (see `fuse-t-nfssrv`).
+      That server must be installed for filesystems linked against this library
+      to mount anything.
+    '';
+    homepage = "https://github.com/macos-fuse-t/libfuse";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ bryanhonof ];
+    platforms = lib.platforms.darwin;
+  };
+})
