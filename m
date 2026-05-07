From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ola: migrate to by-name
Date: Thu, 07 May 2026 05:40:50 +0000
Message-ID: <517544.patch.55aab24f6c15@nixpkgs.nixlore.dev>
In-Reply-To: <517544@nixpkgs.nixlore.dev>
References: <517544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517544/commits/55aab24f6c159b61c1cc7a8934ff979303f1265a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ola/default.nix | 76 --------------------------
 pkgs/by-name/ol/ola/package.nix        | 76 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  4 --
 3 files changed, 76 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/misc/ola/default.nix
 create mode 100644 pkgs/by-name/ol/ola/package.nix

diff --git a/pkgs/applications/misc/ola/default.nix b/pkgs/applications/misc/ola/default.nix
deleted file mode 100644
index 7bd852e245fe..000000000000
--- a/pkgs/applications/misc/ola/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  bison,
-  flex,
-  pkg-config,
-  libftdi1,
-  libuuid,
-  cppunit,
-  protobuf,
-  zlib,
-  avahi,
-  libmicrohttpd,
-  perl,
-  python3,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ola";
-  version = "0.10.9";
-
-  src = fetchFromGitHub {
-    owner = "OpenLightingProject";
-    repo = "ola";
-    tag = version;
-    hash = "sha256-8w8ZT3D/+8Pxl9z2KTXeydVxE5xiPjxZevgmMFgrblU=";
-  };
-  patches = [
-    # Fix build error with GCC 14 due to stricter C++20 compliance (template-id in constructors)
-    (fetchpatch {
-      url = "https://github.com/OpenLightingProject/ola/commit/d9b9c78645c578adb7c07b692842e841c48310be.patch";
-      hash = "sha256-BplSqQv8ztWMpiX/M3/3wvf6LsPTBglh48gHlUoM6rw=";
-    })
-  ];
-  nativeBuildInputs = [
-    autoreconfHook
-    bison
-    flex
-    pkg-config
-    perl
-  ];
-  buildInputs = [
-    # required for ola-ftdidmx plugin (support for 'dumb' FTDI devices)
-    libftdi1
-    libuuid
-    cppunit
-    protobuf
-    zlib
-    avahi
-    libmicrohttpd
-    python3
-  ];
-  propagatedBuildInputs = [
-    (python3.pkgs.protobuf4.override { protobuf = protobuf; })
-    python3.pkgs.numpy
-  ];
-
-  configureFlags = [ "--enable-python-libs" ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Framework for controlling entertainment lighting equipment";
-    homepage = "https://www.openlighting.org/ola/";
-    maintainers = [ ];
-    license = with lib.licenses; [
-      lgpl21
-      gpl2Plus
-    ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/ol/ola/package.nix b/pkgs/by-name/ol/ola/package.nix
new file mode 100644
index 000000000000..3b82152305b5
--- /dev/null
+++ b/pkgs/by-name/ol/ola/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  bison,
+  flex,
+  pkg-config,
+  libftdi1,
+  libuuid,
+  cppunit,
+  protobuf_21,
+  zlib,
+  avahi,
+  libmicrohttpd,
+  perl,
+  python3,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ola";
+  version = "0.10.9";
+
+  src = fetchFromGitHub {
+    owner = "OpenLightingProject";
+    repo = "ola";
+    tag = finalAttrs.version;
+    hash = "sha256-8w8ZT3D/+8Pxl9z2KTXeydVxE5xiPjxZevgmMFgrblU=";
+  };
+  patches = [
+    # Fix build error with GCC 14 due to stricter C++20 compliance (template-id in constructors)
+    (fetchpatch {
+      url = "https://github.com/OpenLightingProject/ola/commit/d9b9c78645c578adb7c07b692842e841c48310be.patch";
+      hash = "sha256-BplSqQv8ztWMpiX/M3/3wvf6LsPTBglh48gHlUoM6rw=";
+    })
+  ];
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    flex
+    pkg-config
+    perl
+  ];
+  buildInputs = [
+    # required for ola-ftdidmx plugin (support for 'dumb' FTDI devices)
+    libftdi1
+    libuuid
+    cppunit
+    protobuf_21
+    zlib
+    avahi
+    libmicrohttpd
+    python3
+  ];
+  propagatedBuildInputs = [
+    (python3.pkgs.protobuf4.override { protobuf = protobuf_21; })
+    python3.pkgs.numpy
+  ];
+
+  configureFlags = [ "--enable-python-libs" ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Framework for controlling entertainment lighting equipment";
+    homepage = "https://www.openlighting.org/ola/";
+    maintainers = [ ];
+    license = with lib.licenses; [
+      lgpl21
+      gpl2Plus
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b38eb4b4920..230711f36dd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2884,10 +2884,6 @@ with pkgs;
 
   nwdiag = with python3Packages; toPythonApplication nwdiag;
 
-  ola = callPackage ../applications/misc/ola {
-    protobuf = protobuf_21;
-  };
-
   ome_zarr = with python3Packages; toPythonApplication ome-zarr;
 
   ophcrack-cli = ophcrack.override { enableGui = false; };
