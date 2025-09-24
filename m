From: "kqr" <a@xkqr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wgrib2: init at 3.7.0
Date: Wed, 24 Sep 2025 14:16:23 +0000
Message-ID: <445805.patch.110ee522bd65@nixpkgs.nixlore.dev>
In-Reply-To: <445805@nixpkgs.nixlore.dev>
References: <445805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445805/commits/110ee522bd65771c11105e96cfaa4183457c736b
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wgrib2/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wg/wgrib2/package.nix

diff --git a/pkgs/by-name/wg/wgrib2/package.nix b/pkgs/by-name/wg/wgrib2/package.nix
new file mode 100644
index 000000000000..b0b555f255bd
--- /dev/null
+++ b/pkgs/by-name/wg/wgrib2/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  nix-update-script,
+  fetchFromGitHub,
+  cmake,
+  nceplibs-g2c,
+  libaec,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wgrib2";
+  version = "3.7.0";
+
+  src = fetchFromGitHub {
+    owner = "NOAA-EMC";
+    repo = "wgrib2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zr+aAtZ4VzFQxjTCJqWg/ZIp1p8r9mSzeS0VSB3u2TM=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    nceplibs-g2c
+    libaec
+  ];
+  cmakeFlags = [
+    # Enable support for JPEG2000 and PNG compression.
+    "-DUSE_G2CLIB_LOW=ON"
+    # Enable support for AEC compression.
+    "-DUSE_AEC=ON"
+  ];
+
+  meta = {
+    description = "Provides functionality for interacting with, reading, writing, and manipulating GRIB2 files";
+    homepage = "https://github.com/NOAA-EMC/wgrib2";
+    longDescription = ''
+      Wgrib2 is a processor for grib2 files. It is a utility and library for
+      manipulating grib files, The utility was designed to be used to reduce the
+      need for custom Fortran programs to read, write and manipulate grib files.
+    '';
+    platforms = lib.platforms.unix;
+    mainProgram = "wgrib2";
+    maintainers = [ lib.maintainers.kqr ];
+  };
+})
