From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libzippp: init 7.1-1.10.1
Date: Sun, 23 Aug 2026 22:32:59 +0000
Message-ID: <555878.patch.ed42124e18c5@nixpkgs.nixlore.dev>
In-Reply-To: <555878@nixpkgs.nixlore.dev>
References: <555878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555878/commits/ed42124e18c525259d35b489829a8e063ee888a4
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libzippp: homepage
---
 pkgs/by-name/li/libzippp/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/libzippp/package.nix

diff --git a/pkgs/by-name/li/libzippp/package.nix b/pkgs/by-name/li/libzippp/package.nix
new file mode 100644
index 000000000000..b5b8e5328153
--- /dev/null
+++ b/pkgs/by-name/li/libzippp/package.nix
@@ -0,0 +1,44 @@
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
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libzippp";
+  version = "7.1-1.10.1";
+
+  src = fetchFromGitHub {
+    owner = "ctabin";
+    repo = "libzippp";
+    rev = "libzippp-v${finalAttrs.version}";
+    hash = "sha256-ffX4UuDKMgSYwIecmJnj+XLnjsMwUbK6rraOk0z4Ma8=";
+  };
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DLIBZIPPP_GNUINSTALLDIRS=ON"
+  ];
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
+  meta = {
+    description = "A C++ wrapper for libzip";
+    homepage = "https://github.com/ctabin/libzippp";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+  };
+})
