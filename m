From: "Kam" <oss@0state.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icey: init at 2.5.1
Date: Mon, 30 Mar 2026 02:27:23 +0000
Message-ID: <504863.patch.b1014cb8ecda@nixpkgs.nixlore.dev>
In-Reply-To: <504863@nixpkgs.nixlore.dev>
References: <504863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504863/commits/b1014cb8ecda0a80dd3a7ea4d3d6d2c48334cfd0
X-GitHub-Login: auscaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icey/package.nix | 75 ++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ic/icey/package.nix

diff --git a/pkgs/by-name/ic/icey/package.nix b/pkgs/by-name/ic/icey/package.nix
new file mode 100644
index 000000000000..fc402fa00239
--- /dev/null
+++ b/pkgs/by-name/ic/icey/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  ffmpeg,
+  libuv,
+  llhttp,
+  minizip,
+  nlohmann_json,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "icey";
+  version = "2.5.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nilstate";
+    repo = "icey";
+    tag = finalAttrs.version;
+    hash = "sha256-vgbKU3z719WXxQcPorF3ts706GhGhmKdGi2MueUW8Og=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    ffmpeg
+    libuv
+    llhttp
+    minizip
+    nlohmann_json
+    openssl
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DUSE_SYSTEM_DEPS=ON"
+    "-DBUILD_TESTS=OFF"
+    "-DBUILD_SAMPLES=OFF"
+    "-DBUILD_APPLICATIONS=OFF"
+    "-DBUILD_FUZZERS=OFF"
+    "-DBUILD_BENCHMARKS=OFF"
+    "-DBUILD_PERF=OFF"
+    "-DBUILD_ALPHA=OFF"
+    "-DCMAKE_DISABLE_FIND_PACKAGE_Doxygen=TRUE"
+    "-DENABLE_NATIVE_ARCH=OFF"
+    "-DWITH_FFMPEG=ON"
+    "-DWITH_LIBDATACHANNEL=OFF"
+    "-DBUILD_MODULE_webrtc=OFF"
+    "-DWITH_OPENCV=OFF"
+  ];
+
+  meta = {
+    description = "C++20 real-time media stack and libwebrtc alternative";
+    homepage = "https://0state.com/icey/";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ auscaster ];
+    platforms = lib.platforms.linux;
+  };
+})
