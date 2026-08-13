From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libwignernj: init at 0.8.0
Date: Thu, 13 Aug 2026 12:26:57 +0000
Message-ID: <552274.patch.ddc3ea563bd7@nixpkgs.nixlore.dev>
In-Reply-To: <552274@nixpkgs.nixlore.dev>
References: <552274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552274/commits/ddc3ea563bd74acda9ea6858c0b4520a2ed54016
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwignernj/package.nix      | 50 ++++++++++++++++++++
 pkgs/by-name/li/libwignernj/pkg-config.patch | 30 ++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/li/libwignernj/package.nix
 create mode 100644 pkgs/by-name/li/libwignernj/pkg-config.patch

diff --git a/pkgs/by-name/li/libwignernj/package.nix b/pkgs/by-name/li/libwignernj/package.nix
new file mode 100644
index 000000000000..d98dad2b3131
--- /dev/null
+++ b/pkgs/by-name/li/libwignernj/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  gfortran,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libwignernj";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "susilehtola";
+    repo = "libwignernj";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NJcLW+nFgQADOgvmYU8iNffiXYVgmTMeaUkDKbsgHAg=";
+  };
+
+  patches = [
+    ./pkg-config.patch
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/wignernj/wignernjTargets.cmake --replace \
+      'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' \
+      'INTERFACE_INCLUDE_DIRECTORIES "${placeholder "dev"}/include"'
+  '';
+
+  meta = {
+    description = "Exact evaluation of Wigner symbols and Clebsch-Gordan coefficients in C99";
+    homepage = "https://github.com/susilehtola/libwignernj";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.markuskowa ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/li/libwignernj/pkg-config.patch b/pkgs/by-name/li/libwignernj/pkg-config.patch
new file mode 100644
index 000000000000..f2e7f98c2c9c
--- /dev/null
+++ b/pkgs/by-name/li/libwignernj/pkg-config.patch
@@ -0,0 +1,30 @@
+diff --git a/libwignernj.pc.in b/libwignernj.pc.in
+index 7be95cd..ad1fbfa 100644
+--- a/libwignernj.pc.in
++++ b/libwignernj.pc.in
+@@ -2,8 +2,8 @@
+ # Copyright (c) 2026 Susi Lehtola
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_INCLUDEDIR@
+ 
+ Name: libwignernj
+ Description: Exact Wigner 3j/6j/9j symbols and related coefficients via prime factorization
+diff --git a/libwignernj_f03.pc.in b/libwignernj_f03.pc.in
+index 0850d25..10d34e9 100644
+--- a/libwignernj_f03.pc.in
++++ b/libwignernj_f03.pc.in
+@@ -2,8 +2,8 @@
+ # Copyright (c) 2026 Susi Lehtola
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_INCLUDEDIR@
+ moddir=${includedir}/wignernj/fortran
+ 
+ Name: libwignernj_f03
