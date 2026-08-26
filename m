From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libzippp: init at 7.1-1.10.1
Date: Wed, 26 Aug 2026 13:40:17 +0000
Message-ID: <556738.patch.c0014ffc1fd4@nixpkgs.nixlore.dev>
In-Reply-To: <556738@nixpkgs.nixlore.dev>
References: <556738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556738/commits/c0014ffc1fd434d1e73ce2e90cbd7d50e89f7c19
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Herwig Hochleitner <herwig@bendlas.net>
---
 pkgs/by-name/li/libzippp/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/li/libzippp/package.nix

diff --git a/pkgs/by-name/li/libzippp/package.nix b/pkgs/by-name/li/libzippp/package.nix
new file mode 100644
index 000000000000..df91e0e520f4
--- /dev/null
+++ b/pkgs/by-name/li/libzippp/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libzip,
+  zlib,
+  bzip2,
+  xz,
+  zstd,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libzippp";
+  version = "7.1-1.10.1";
+
+  src = fetchFromGitHub {
+    owner = "ctabin";
+    repo = "libzippp";
+    tag = "libzippp-v${finalAttrs.version}";
+    hash = "sha256-ffX4UuDKMgSYwIecmJnj+XLnjsMwUbK6rraOk0z4Ma8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    libzip
+    zlib
+    bzip2
+    xz
+    zstd
+  ];
+
+  postPatch = ''
+    # https://github.com/ctabin/libzippp/issues/243
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'VERSION 6.0.0' 'VERSION ${lib.head (lib.splitString "-" finalAttrs.version)}.0'
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DLIBZIPPP_GNUINSTALLDIRS=ON"
+  ];
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "A C++ wrapper for libzip";
+    longDescription = ''
+      libzippp is a simple basic C++ wrapper around the libzip library.
+      It is meant to be a portable and easy-to-use library for ZIP handling.
+    '';
+    homepage = "https://github.com/ctabin/libzippp";
+    license = lib.licenses.bsd3;
+    pkgConfigModules = [ "libzippp" ];
+    platforms = lib.platforms.all;
+  };
+})
