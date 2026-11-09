From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5_1_10: remove
Date: Mon, 09 Nov 2026 14:46:47 +0000
Message-ID: <585510.patch.caa1e14d95db@nixpkgs.nixlore.dev>
In-Reply-To: <585510@nixpkgs.nixlore.dev>
References: <585510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585510/commits/caa1e14d95db55b12f5a3c594e7a4a7dd4c37329
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is not referenced anymore in nixpkgs
---
 pkgs/by-name/hd/hdf5_1_10/package.nix | 65 ---------------------------
 1 file changed, 65 deletions(-)
 delete mode 100644 pkgs/by-name/hd/hdf5_1_10/package.nix

diff --git a/pkgs/by-name/hd/hdf5_1_10/package.nix b/pkgs/by-name/hd/hdf5_1_10/package.nix
deleted file mode 100644
index 7c0392deddc9..000000000000
--- a/pkgs/by-name/hd/hdf5_1_10/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  removeReferencesTo,
-  cppSupport ? true,
-  zlibSupport ? true,
-  zlib,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  javaSupport ? false,
-  jdk,
-}:
-
-let
-  inherit (lib) optional;
-in
-
-stdenv.mkDerivation rec {
-  version = "1.10.11";
-  pname = "hdf5";
-  src = fetchurl {
-    url = "https://support.hdfgroup.org/ftp/HDF5/releases/hdf5-${lib.versions.majorMinor version}/${pname}-${version}/src/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-Cvx32lxGIXcJR1u++8qRwMtvHqYozNjDYZbPbFpN4wQ=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  buildInputs = optional javaSupport jdk;
-
-  nativeBuildInputs = [ removeReferencesTo ];
-
-  propagatedBuildInputs = optional zlibSupport zlib;
-
-  configureFlags =
-    optional enableShared "--enable-shared"
-    ++ optional javaSupport "--enable-java"
-    ++ optional cppSupport "--enable-cxx";
-
-  patches = [ ];
-
-  postInstall = ''
-    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
-    moveToOutput 'bin/h5cc' "''${!outputDev}"
-    moveToOutput 'bin/h5c++' "''${!outputDev}"
-    moveToOutput 'bin/h5fc' "''${!outputDev}"
-    moveToOutput 'bin/h5pcc' "''${!outputDev}"
-  '';
-
-  meta = {
-    description = "Data model, library, and file format for storing and managing data";
-    longDescription = ''
-      HDF5 supports an unlimited variety of datatypes, and is designed for flexible and efficient
-      I/O and for high volume and complex data. HDF5 is portable and is extensible, allowing
-      applications to evolve in their use of HDF5. The HDF5 Technology suite includes tools and
-      applications for managing, manipulating, viewing, and analyzing data in the HDF5 format.
-    '';
-    license = lib.licenses.bsd3; # Lawrence Berkeley National Labs BSD 3-Clause variant
-    maintainers = with lib.maintainers; [ stephen-huan ];
-    homepage = "https://www.hdfgroup.org/HDF5/";
-    platforms = lib.platforms.unix;
-  };
-}
