From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: Propagate qt6 when built withQt6
Date: Mon, 29 Jun 2026 18:06:43 +0000
Message-ID: <536748.patch.b3f0180c4a57@nixpkgs.nixlore.dev>
In-Reply-To: <536748@nixpkgs.nixlore.dev>
References: <536748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536748/commits/b3f0180c4a576b249754c75803e91ec3645da404
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt6 is required by downstream packages, because it is referenced in
generated CMake files. This can be seen easily by running:

    $ rg -F 'find_package(Qt6' $(nix-build -A vtkWithQt6)
    /nix/store/cyyrdnp8z0kkllm9p9gnzkpd5fgx71gr-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake
    215:  find_package(Qt6
    1014:  find_package(Qt6
    1061:  find_package(Qt6
    1108:  find_package(Qt6

Without this change, downstream packages can fail with CMake errors
similar to the following:

    CMake Warning at /nix/store/89qm6ksd5ha06fjq4dkzfq777qbangzp-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:1108 (find_package):
      By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
      asked CMake to find a package configuration file provided by "Qt6", but
      CMake did not find one.

      Could not find a package configuration file provided by "Qt6" (requested
      version 6.11) with any of the following names:

        Qt6Config.cmake
        qt6-config.cmake

      Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
      to a directory containing one of the above files.  If "Qt6" provides a
      separate development package or SDK, be sure it has been installed.
---
 pkgs/development/libraries/vtk/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 2c55cb56a380..6c52ff092229 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -219,6 +219,9 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     gl2ps
   ]
+  ++ lib.optionals withQt6 [
+    qt6.qttools
+  ]
   # create meta package providing dist-info for python3Pacakges.vtk that common cmake build does not do
   ++ lib.optionals pythonSupport [
     (python3Packages.mkPythonMetaPackage {
