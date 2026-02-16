From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcfm: modernize derivation
Date: Mon, 16 Feb 2026 19:48:39 +0000
Message-ID: <491127.patch.f0500ffd867e@nixpkgs.nixlore.dev>
In-Reply-To: <491127@nixpkgs.nixlore.dev>
References: <491127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491127/commits/f0500ffd867ea4f285787e4075e4d8b8b558c46f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/MCFM/package.nix | 53 --------------------------------
 pkgs/by-name/mc/mcfm/package.nix | 53 ++++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/mc/MCFM/package.nix
 create mode 100644 pkgs/by-name/mc/mcfm/package.nix

diff --git a/pkgs/by-name/mc/MCFM/package.nix b/pkgs/by-name/mc/MCFM/package.nix
deleted file mode 100644
index 4ed8058f37d2..000000000000
--- a/pkgs/by-name/mc/MCFM/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  fetchurl,
-  cmake,
-  gfortran,
-  gccStdenv,
-  lhapdf,
-}:
-let
-  stdenv = gccStdenv;
-  lhapdf' = lhapdf.override {
-    stdenv = gccStdenv;
-    python3 = null;
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "MCFM";
-  version = "10.0.1";
-
-  src = fetchurl {
-    url = "https://mcfm.fnal.gov/downloads/${pname}-${version}.tar.gz";
-    sha256 = "sha256-3Dg4KoILb0XhgGkzItDh/1opCtYrrIvtbuALYqPUvE8=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'target_link_libraries(mcfm lhapdf_lib)' \
-                'target_link_libraries(mcfm ''${lhapdf_lib})'
-
-    substituteInPlace qcdloop-2.0.5/CMakeLists.txt \
-    --replace-fail 'cmake_minimum_required (VERSION 3.0.2)' \
-    'cmake_minimum_required (VERSION 3.15)'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    gfortran
-  ];
-  buildInputs = [ lhapdf' ];
-
-  cmakeFlags = [
-    "-Duse_external_lhapdf=ON"
-    "-Duse_internal_lhapdf=OFF"
-  ];
-
-  meta = {
-    description = "Monte Carlo for FeMtobarn processes";
-    homepage = "https://mcfm.fnal.gov";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ veprbl ];
-    platforms = lib.platforms.x86_64;
-  };
-}
diff --git a/pkgs/by-name/mc/mcfm/package.nix b/pkgs/by-name/mc/mcfm/package.nix
new file mode 100644
index 000000000000..ef149b53a875
--- /dev/null
+++ b/pkgs/by-name/mc/mcfm/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchurl,
+  cmake,
+  gfortran,
+  gccStdenv,
+  lhapdf,
+}:
+let
+  stdenv = gccStdenv;
+  lhapdf' = lhapdf.override {
+    stdenv = gccStdenv;
+    python3 = null;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "MCFM";
+  version = "10.0.1";
+
+  src = fetchurl {
+    url = "https://mcfm.fnal.gov/downloads/MCFM-${finalAttrs.version}.tar.gz";
+    hash = "sha256-3Dg4KoILb0XhgGkzItDh/1opCtYrrIvtbuALYqPUvE8=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'target_link_libraries(mcfm lhapdf_lib)' \
+                'target_link_libraries(mcfm ''${lhapdf_lib})'
+
+    substituteInPlace qcdloop-2.0.5/CMakeLists.txt \
+    --replace-fail 'cmake_minimum_required (VERSION 3.0.2)' \
+    'cmake_minimum_required (VERSION 3.15)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
+  buildInputs = [ lhapdf' ];
+
+  cmakeFlags = [
+    "-Duse_external_lhapdf=ON"
+    "-Duse_internal_lhapdf=OFF"
+  ];
+
+  meta = {
+    description = "Monte Carlo for FeMtobarn processes";
+    homepage = "https://mcfm.fnal.gov";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ veprbl ];
+    platforms = lib.platforms.x86_64;
+  };
+})
