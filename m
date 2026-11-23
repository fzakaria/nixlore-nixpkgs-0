From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hdf5: fix cmake for fortran modules
Date: Mon, 23 Nov 2026 16:56:22 +0000
Message-ID: <592191.patch.f5451dfe24cf@nixpkgs.nixlore.dev>
In-Reply-To: <592191@nixpkgs.nixlore.dev>
References: <592191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592191/commits/f5451dfe24cf9dae0ca8c2e4de45629b94c93a1b
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 9d77cb06ec1a..0179d3694556 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -84,9 +84,13 @@ stdenv.mkDerivation (finalAttrs: {
     # HDF5_INSTALL_INCLUDE_DIR is absolute (CMAKE_INSTALL_INCLUDEDIR), so prefixing
     # it with $<INSTALL_PREFIX> yields ''${_IMPORT_PREFIX}//nix/store/... in the
     # exported targets. INSTALL_INTERFACE handles relative paths on its own.
-    for f in $(grep -rlF --include=CMakeLists.txt '$<INSTALL_PREFIX>/''${HDF5_INSTALL_INCLUDE_DIR}' .); do
-      substituteInPlace "$f" \
-        --replace-fail '$<INSTALL_PREFIX>/''${HDF5_INSTALL_INCLUDE_DIR}' "\''${HDF5_INSTALL_INCLUDE_DIR}"
+    # The same applies to HDF5_INSTALL_MODULE_DIR (Fortran modules), which is
+    # derived from HDF5_INSTALL_INCLUDE_DIR.
+    for dir in HDF5_INSTALL_INCLUDE_DIR HDF5_INSTALL_MODULE_DIR; do
+      for f in $(grep -rlF --include=CMakeLists.txt "\$<INSTALL_PREFIX>/\''${$dir}" .); do
+        substituteInPlace "$f" \
+          --replace-fail "\$<INSTALL_PREFIX>/\''${$dir}" "\''${$dir}"
+      done
     done
 
     # The hardcoded relative "include" is resolved against $out, which has no headers.
