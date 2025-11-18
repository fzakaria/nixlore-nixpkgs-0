From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegli: init at 0-unstable-2025-02-11
Date: Tue, 18 Nov 2025 20:07:34 +0000
Message-ID: <462987.patch.bd03a82749ff@nixpkgs.nixlore.dev>
In-Reply-To: <462987@nixpkgs.nixlore.dev>
References: <462987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462987/commits/bd03a82749ff06c6f959c7a0519c01721f052a2c
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpegli/package.nix | 90 ++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/jp/jpegli/package.nix

diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
new file mode 100644
index 000000000000..65095bff49c0
--- /dev/null
+++ b/pkgs/by-name/jp/jpegli/package.nix
@@ -0,0 +1,90 @@
+{
+  stdenv,
+  lib,
+  asciidoc,
+  brotli,
+  cmake,
+  fetchFromGitHub,
+  giflib,
+  gtest,
+  lcms2,
+  libjpeg,
+  libhwy,
+  libpng,
+  ninja,
+  openexr,
+  pkg-config,
+  python3Minimal,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation {
+  pname = "jpegli";
+  version = "0-unstable-2025-02-11";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "jpegli";
+    rev = "bc19ca2393f79bfe0a4a9518f77e4ad33ce1ab7a";
+    hash = "sha256-8th+QHLOoAIbSJwFyaBxUXoCXwj7K7rgg/cCK7LgOb0=";
+    fetchSubmodules = true;
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    asciidoc
+    cmake
+    ninja
+    pkg-config
+    python3Minimal
+  ];
+
+  buildInputs = [
+    brotli
+    giflib
+    gtest
+    lcms2
+    libhwy
+    libjpeg
+    libpng
+    openexr
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "JPEGXL_ENABLE_JPEGLI_LIBJPEG" false)
+    (lib.cmakeBool "JPEGXL_BUNDLE_LIBPNG" false)
+    (lib.cmakeBool "JPEGXL_FORCE_SYSTEM_BROTLI" true)
+    (lib.cmakeBool "JPEGXL_FORCE_SYSTEM_GTEST" true)
+    (lib.cmakeBool "JPEGXL_FORCE_SYSTEM_LCMS2" true)
+    (lib.cmakeBool "JPEGXL_FORCE_SYSTEM_HWY" true)
+    # Enable hardware-dependent optimizations
+    (lib.cmakeBool "JPEGXL_ENABLE_SIZELESS_VECTORS" true)
+    (lib.cmakeBool "JPEGXL_ENABLE_AVX512" true)
+    (lib.cmakeBool "JPEGXL_ENABLE_AVX512_SPR" true)
+    (lib.cmakeBool "JPEGXL_ENABLE_AVX512_ZEN4" true)
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  };
+
+  meta = {
+    description = "Improved JPEG encoder and decoder implementation";
+    homepage = "https://github.com/google/jpegli";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      jwillikers
+      leiserfg
+    ];
+    mainProgram = "cjpegli";
+  };
+}
