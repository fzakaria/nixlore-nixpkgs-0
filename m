From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xfitter: remove
Date: Tue, 23 Dec 2025 18:47:32 +0000
Message-ID: <473642.patch.4ca65a76514f@nixpkgs.nixlore.dev>
In-Reply-To: <473642@nixpkgs.nixlore.dev>
References: <473642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473642/commits/4ca65a76514f9ca12c6e58c3f5da9f002dadfc9a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ....f-use-correct-types-in-calls-to-DSY.patch | 50 -----------
 pkgs/by-name/xf/xfitter/package.nix           | 88 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 138 deletions(-)
 delete mode 100644 pkgs/by-name/xf/xfitter/0001-src-GetChisquare.f-use-correct-types-in-calls-to-DSY.patch
 delete mode 100644 pkgs/by-name/xf/xfitter/package.nix

diff --git a/pkgs/by-name/xf/xfitter/0001-src-GetChisquare.f-use-correct-types-in-calls-to-DSY.patch b/pkgs/by-name/xf/xfitter/0001-src-GetChisquare.f-use-correct-types-in-calls-to-DSY.patch
deleted file mode 100644
index dd43e17cc7a2..000000000000
--- a/pkgs/by-name/xf/xfitter/0001-src-GetChisquare.f-use-correct-types-in-calls-to-DSY.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -54,21 +54,7 @@ endif()
- endif()
- 
- #Use c preprocessor with fortran
--
--if(UNIX AND NOT APPLE)
--  set(CMAKE_Fortran_FLAGS "-cpp -Wno-argument-mismatch")
--endif()
--
--if(APPLE)
--  set(CMAKE_Fortran_FLAGS "-cpp -fallow-argument-mismatch")
--endif()
--
--
--if (CMAKE_MAJOR_VERSION VERSION_GREATER_EQUAL "3")
--if(CMAKE_Fortran_COMPILER_VERSION VERSION_GREATER_EQUAL "10")
--  set(CMAKE_Fortran_FLAGS "-cpp -fallow-argument-mismatch")
--endif()
--endif()
-+set(CMAKE_Fortran_FLAGS "-cpp")
- 
- 
- #For Fortran
-diff --git a/src/GetChisquare.f b/src/GetChisquare.f
-index b21413fe..28391bcb 100644
---- a/src/GetChisquare.f
-+++ b/src/GetChisquare.f
-@@ -2418,8 +2418,8 @@ C> @Brief Interface to lapack, to dynamically allocate work arrays
-       integer NCovar, NDimCovar
-       double precision Covar(NDimCovar,NDimCovar), EigenValues(NCovar)
-       integer IFail
--      double precision Work
--      integer IWork
-+      double precision Work(1)
-+      integer IWork(1)
-       Character*80 msg
- C---------------------------------------------------------------
- C Determine optimal size of the work array:
-@@ -2432,7 +2432,7 @@ C Determine optimal size of the work array:
-      $     int(work)+1, iwork
-       call HF_ERRLOG(14121701,msg)
-       call MyDSYEVD2(NCovar,Covar,NDimCovar, EigenValues,
--     $     int(work)+1,iwork,ifail)
-+     $     int(work(1))+1,iwork(1),ifail)
- 
-       end
- 
diff --git a/pkgs/by-name/xf/xfitter/package.nix b/pkgs/by-name/xf/xfitter/package.nix
deleted file mode 100644
index c867258bbaee..000000000000
--- a/pkgs/by-name/xf/xfitter/package.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  apfel,
-  apfelgrid,
-  applgrid,
-  blas,
-  ceres-solver,
-  cmake,
-  gfortran,
-  gsl,
-  lapack,
-  lhapdf,
-  libtirpc,
-  libyaml,
-  yaml-cpp,
-  pkg-config,
-  qcdnum,
-  root,
-  zlib,
-}:
-
-stdenv.mkDerivation {
-  pname = "xfitter";
-  version = "2.2.0";
-
-  src = fetchFromGitLab {
-    owner = "fitters";
-    repo = "xfitter";
-    tag = "2.2.0_Future_Freeze";
-    domain = "gitlab.cern.ch";
-    hash = "sha256-wanxgldvBEuAEOeVok3XgRVStcn9APd+Nj7vpRZUtGs=";
-  };
-
-  patches = [
-    # Avoid need for -fallow-argument-mismatch
-    ./0001-src-GetChisquare.f-use-correct-types-in-calls-to-DSY.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    gfortran
-    pkg-config
-  ];
-  buildInputs = [
-    apfel
-    apfelgrid
-    applgrid
-    blas
-    ceres-solver
-    lhapdf
-    lapack
-    libyaml
-    root
-    qcdnum
-    gsl
-    yaml-cpp
-    zlib
-  ]
-  ++ lib.optional (stdenv.hostPlatform.libc == "glibc") libtirpc;
-
-  preConfigure = ''
-    substituteInPlace "CMakeLists.txt" \
-      --replace-fail 'cmake_minimum_required(VERSION 2.8.12.2)' \
-                     'cmake_minimum_required(VERSION 3.10)'
-  '';
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.libc == "glibc"
-  ) "-I${libtirpc.dev}/include/tirpc";
-  NIX_LDFLAGS = lib.optional (stdenv.hostPlatform.libc == "glibc") "-ltirpc";
-
-  hardeningDisable = [ "format" ];
-
-  # workaround wrong library IDs
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ln -sv "$out/lib/xfitter/"* "$out/lib/"
-  '';
-
-  meta = {
-    description = "Open source QCD fit framework designed to extract PDFs and assess the impact of new data";
-    license = lib.licenses.gpl3;
-    homepage = "https://www.xfitter.org/xFitter";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5a0a032508a3..8d4be9208ae9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1916,6 +1916,7 @@ mapAliases {
   xf86videovmware = xf86-video-vmware; # Added 2026-01-19
   xf86videovoodoo = xf86-video-voodoo; # Added 2026-01-19
   xf86videowsfb = throw "The Xorg BSD wsdisplay framebuffer video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
+  xfitter = throw "'xfitter' has been removed"; # Added 2025-12-23
   xflux = throw "'xflux' has been removed as it was unmaintained"; # Added 2025-08-22
   xflux-gui = throw "'xflux-gui' has been removed as it was unmaintained"; # Added 2025-08-22
   xinput_calibrator = xinput-calibrator; # Added 2025-08-28
