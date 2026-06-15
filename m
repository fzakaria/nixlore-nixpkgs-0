From: "martins3" <hubachelar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crash-utility: init at 9.0.2
Date: Mon, 15 Jun 2026 03:28:38 +0000
Message-ID: <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
In-Reply-To: <531858@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858/commits/1c0f094ea2cd52485c307ac3843ded778736c3f5
X-GitHub-Login: Martins3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: martins3 <hubachelar@gmail.com>
---
 pkgs/by-name/cr/crash-utility/package.nix | 103 ++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/cr/crash-utility/package.nix

diff --git a/pkgs/by-name/cr/crash-utility/package.nix b/pkgs/by-name/cr/crash-utility/package.nix
new file mode 100644
index 000000000000..6ae1c0010c83
--- /dev/null
+++ b/pkgs/by-name/cr/crash-utility/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  bison,
+  flex,
+  texinfo,
+  ncurses,
+  zlib,
+  lzo,
+  snappy,
+  zstd,
+  gmp,
+  mpfr,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "crash-utility";
+  version = "9.0.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crash-utility";
+    repo = "crash";
+    tag = finalAttrs.version;
+    hash = "sha256-6FxPBAFFTO3lZXYkp02Nj5HytGEcqswqRoof0cmHNKU=";
+  };
+
+  # crash bundles a patched gdb whose version is tied to the crash release.
+  # The gdb-16.2.patch below, the Makefile's GDB_16.2_* variables, and the
+  # upstream README all expect exactly gdb 16.2, so pin it explicitly.
+  gdbSrc = fetchurl {
+    url = "https://ftp.gnu.org/gnu/gdb/gdb-16.2.tar.gz";
+    hash = "sha256-vcHaSgMygKx1Ln00sEGO+qRb7QkyNcuI5i6pYXUqN/g=";
+  };
+
+  postUnpack = ''
+    cp ${finalAttrs.gdbSrc} source/gdb-16.2.tar.gz
+  '';
+
+  nativeBuildInputs = [
+    bison
+    flex
+    texinfo
+  ];
+
+  buildInputs = [
+    ncurses
+    zlib
+    lzo
+    snappy
+    zstd
+    gmp
+    mpfr
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "/usr/bin/install" "install" \
+      --replace-fail 'INSTALLDIR=''${DESTDIR}/usr/bin' "INSTALLDIR=$out/bin"
+
+    substituteInPlace gdb-16.2.patch \
+      --replace-fail "/bin/cat" "cat"
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  makeFlags = [
+    "RPMPKG=${finalAttrs.version}"
+  ];
+
+  buildFlags = [
+    "lzo"
+    "snappy"
+    "zstd"
+  ];
+
+  postInstall = ''
+    install -Dm644 crash.8 $man/share/man/man8/crash.8
+    install -Dm644 defs.h $dev/include/crash/defs.h
+  '';
+
+  meta = {
+    description = "Linux kernel crash analysis utility";
+    longDescription = ''
+      A self-contained tool that can be used to investigate either live
+      systems or kernel core dumps created from dump creation facilities
+      such as kdump, kvmdump, xendump, netdump, diskdump and others.
+    '';
+    homepage = "https://crash-utility.github.io/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "crash";
+    maintainers = with lib.maintainers; [ Martins3 ];
+    platforms = lib.platforms.linux;
+  };
+})
