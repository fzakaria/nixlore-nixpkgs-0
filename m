From: "BlockListed" <44610569+BlockListed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seastar: add seastar package at version 25.05
Date: Fri, 27 Feb 2026 22:37:22 +0000
Message-ID: <495007.patch.86d724874f42@nixpkgs.nixlore.dev>
In-Reply-To: <495007@nixpkgs.nixlore.dev>
References: <495007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495007/commits/86d724874f425f5e3c684eeb7ed2ec25f2ba4cb0
X-GitHub-Login: BlockListed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add seastar metadata

fix seastar install prefix

add io_uring to seastar

remove useless comment

switch to fmt_11, since seastar uses deprecated functions

fix formatting

switch to lib.cmakeBool

fix description
---
 pkgs/by-name/se/seastar/package.nix | 76 +++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/se/seastar/package.nix

diff --git a/pkgs/by-name/se/seastar/package.nix b/pkgs/by-name/se/seastar/package.nix
new file mode 100644
index 000000000000..231264083aca
--- /dev/null
+++ b/pkgs/by-name/se/seastar/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  boost,
+  c-ares,
+  fmt_11,
+  lz4,
+  gnutls,
+  hwloc,
+  lksctp-tools,
+  yaml-cpp,
+  protobuf,
+  ragel,
+  valgrind,
+  openssl,
+  doxygen,
+  python3,
+  xfsprogs,
+  liburing,
+  useIoUring ? true,
+}:
+stdenv.mkDerivation rec {
+  pname = "seastar";
+  version = "25.05.0";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    ragel
+    valgrind
+    openssl
+    doxygen
+    python3
+  ];
+
+  buildInputs = [
+    boost
+    c-ares
+    fmt_11
+    lz4
+    gnutls
+    hwloc
+    lksctp-tools
+    yaml-cpp
+    protobuf
+    xfsprogs
+  ]
+  ++ lib.optional useIoUring liburing;
+
+  postPatch = ''
+    patchShebangs scripts
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '$'"{CMAKE_INSTALL_PREFIX}/"'$'"{CMAKE_INSTALL_LIBDIR}" '$'"{CMAKE_INSTALL_FULL_LIBDIR}" \
+      --replace-fail "-I"'$'"{CMAKE_INSTALL_PREFIX}/"'$'"{CMAKE_INSTALL_INCLUDEDIR}" '$'"{CMAKE_INSTALL_FULL_INCLUDEDIR}"
+  '';
+
+  src = fetchFromGitHub {
+    owner = "scylladb";
+    repo = "seastar";
+    tag = "seastar-${version}";
+    hash = "sha256-d8n+razhGQZ9YV37Fp0RzKC0DHdwnohe87PgVSkymGA=";
+  };
+
+  cmakeFlags = lib.optional useIoUring (lib.cmakeBool "Seastar_IO_URING" true);
+
+  meta = with lib; {
+    description = "High performance server-side application framework";
+    homepage = "https://github.com/scylladb/seastar";
+    changelog = "https://github.com/scylladb/seastar/releases/tag/seastar-${src.tag}";
+    license = licenses.asl20;
+  };
+}
