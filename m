From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gnudatalanguage: format
Date: Sat, 07 Nov 2026 00:43:55 +0000
Message-ID: <584219.patch.232f2f774157@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/232f2f77415757d4d8d1040e5da2bfff759abafd
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/gnudatalanguage/default.nix  | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
index a408bddb22e9..dd7933f99eb3 100644
--- a/pkgs/development/interpreters/gnudatalanguage/default.nix
+++ b/pkgs/development/interpreters/gnudatalanguage/default.nix
@@ -176,22 +176,24 @@ stdenv.mkDerivation (finalAttrs: {
     (python3.withPackages (ps: with ps; [ numpy ]))
   ];
 
-  cmakeFlags = [ "-DSZIPDIR=${libaec}" ]
-    ++ lib.optional (!enableHDF4) "-DHDF=OFF"
-    ++ [ (if enableHDF5 then "-DHDF5DIR=${hdf5-custom}" else "-DHDF5=OFF") ]
-    ++ lib.optional (!enableNetCDF) "-DNETCDF=OFF"
-    ++ lib.optional (!enablePlplotDrivers) "-DINTERACTIVE_GRAPHICS=OFF"
-    ++ lib.optional (!enableGRIB) "-DGRIB=OFF"
-    ++ lib.optional (!enableGLPK) "-DGLPK=OFF"
-    ++ lib.optional (!enableWX) "-DWXWIDGETS=OFF"
-    ++ lib.optionals enableXWin [
-      "-DX11=ON"
-      "-DX11DIR=${plplot-with-drivers.libx11}"
-    ]
-    ++ lib.optionals enableMPI [
-      "-DMPI=ON"
-      "-DMPIDIR=${mpi}"
-    ];
+  cmakeFlags = [
+    "-DSZIPDIR=${libaec}"
+  ]
+  ++ lib.optional (!enableHDF4) "-DHDF=OFF"
+  ++ [ (if enableHDF5 then "-DHDF5DIR=${hdf5-custom}" else "-DHDF5=OFF") ]
+  ++ lib.optional (!enableNetCDF) "-DNETCDF=OFF"
+  ++ lib.optional (!enablePlplotDrivers) "-DINTERACTIVE_GRAPHICS=OFF"
+  ++ lib.optional (!enableGRIB) "-DGRIB=OFF"
+  ++ lib.optional (!enableGLPK) "-DGLPK=OFF"
+  ++ lib.optional (!enableWX) "-DWXWIDGETS=OFF"
+  ++ lib.optionals enableXWin [
+    "-DX11=ON"
+    "-DX11DIR=${plplot-with-drivers.libx11}"
+  ]
+  ++ lib.optionals enableMPI [
+    "-DMPI=ON"
+    "-DMPIDIR=${mpi}"
+  ];
 
   # Tests are failing on Hydra:
   # ./src/common/dpycmn.cpp(137): assert ""IsOk()"" failed in GetClientArea(): invalid wxDisplay object
