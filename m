From: "kqr" <a@xkqr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nceplibs-g2c: init at 2.2.0
Date: Wed, 24 Sep 2025 14:16:22 +0000
Message-ID: <445805.patch.d161b19ace07@nixpkgs.nixlore.dev>
In-Reply-To: <445805@nixpkgs.nixlore.dev>
References: <445805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445805/commits/d161b19ace07005b6b5f5cb53d937b10bf5f8324
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nceplibs-g2c/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/nc/nceplibs-g2c/package.nix

diff --git a/pkgs/by-name/nc/nceplibs-g2c/package.nix b/pkgs/by-name/nc/nceplibs-g2c/package.nix
new file mode 100644
index 000000000000..e2e725beba1c
--- /dev/null
+++ b/pkgs/by-name/nc/nceplibs-g2c/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  nix-update-script,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libjpeg,
+  jasper,
+  libpng,
+  libz,
+  openjpeg,
+  libaec,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nceplibs-g2c";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "NOAA-EMC";
+    repo = "NCEPLIBS-g2c";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sIijCmmSy9SXvN31mbX5pJA6mNX3PrLbQWFC5ar5IUg=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libjpeg
+    jasper
+    libpng
+    libz
+    libaec
+  ];
+
+  meta = {
+    description = "C decoder/encoder routines for GRIB edition 2";
+    homepage = "https://github.com/NOAA-EMC/NCEPLIBS-g2c";
+    longDescription = ''
+      This library contains C decoder/encoder routines for GRIB edition 2.
+
+      GRIdded Binary or General Regularly-distributed Information in Binary form
+      (GRIB) is a data format for meteorological and forecast data, standardized
+      by the World Meteorological Organization (WMO). GRIB edition 2 (GRIB2) was
+      approved by the WMO is 2003.
+
+      The NCEPLIBS-g2c library is used by wgrib2, grib2io, GRaDS, and Model
+      Evaluation Tools (MET) projects, among others.
+    '';
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.kqr ];
+  };
+})
