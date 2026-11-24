From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comaps: 2026.08.31-14 -> 2026.11.07-16
Date: Tue, 24 Nov 2026 00:19:48 +0000
Message-ID: <592345.patch.0d842238271b@nixpkgs.nixlore.dev>
In-Reply-To: <592345@nixpkgs.nixlore.dev>
References: <592345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592345/commits/0d842238271bb8307271cc9b333368518f5ba073
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comaps/package.nix                 | 12 ++++++------
 pkgs/by-name/co/comaps/use-vendored-protobuf.patch | 11 +++++------
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
index 151d30630f3e..ceb24078a457 100644
--- a/pkgs/by-name/co/comaps/package.nix
+++ b/pkgs/by-name/co/comaps/package.nix
@@ -37,19 +37,19 @@ let
   };
 
   # Update mapRev based on v field and mapSeries near the top in https://codeberg.org/comaps/comaps/src/branch/main/data/countries.txt
-  mapSeries = "2026.06.28";
-  mapRev = 260830;
+  mapSeries = "2026.10.27";
+  mapRev = 261105;
 
   worldMap = fetchurl {
     name = "World-${mapSeries}-${toString mapRev}.mwm";
     url = "https://mapgen-fi-1.comaps.app/maps/${mapSeries}/${toString mapRev}/World.mwm";
-    hash = "sha256-TcaGJK8xAkceA7wFsCrYt6euOnts0w7LZCKLFPnU3wM=";
+    hash = "sha256-vzw5XtJZuXF/8p+Umv5vQB7J0zsxtEtBi3LGrrRqkNs=";
   };
 
   worldCoasts = fetchurl {
     name = "WorldCoasts-${mapSeries}-${toString mapRev}.mwm";
     url = "https://mapgen-fi-1.comaps.app/maps/${mapSeries}/${toString mapRev}/WorldCoasts.mwm";
-    hash = "sha256-pNb0cLGRN6YkliraL+DZyAPh+JJSM6vTzoejeKvi/oc=";
+    hash = "sha256-cjDWCVmIC4ayIEc5cRfQZrdzGQcjinzvSs2qCRebfIo=";
   };
 
   pythonEnv = python3.withPackages (
@@ -60,7 +60,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "comaps";
-  version = "2026.08.31-14";
+  version = "2026.11.07-16";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "comaps";
     repo = "comaps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mnLvDuXCi7guw0vU3TnqmvvgB1l7mN/AKwtF/79LGd4=";
+    hash = "sha256-wKpbcWdhu+GPrs+9yt62cnmCGRP5L3SxrbUed13gK7w=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/co/comaps/use-vendored-protobuf.patch b/pkgs/by-name/co/comaps/use-vendored-protobuf.patch
index e9645fc7bbd3..01036998bec2 100644
--- a/pkgs/by-name/co/comaps/use-vendored-protobuf.patch
+++ b/pkgs/by-name/co/comaps/use-vendored-protobuf.patch
@@ -26,12 +26,12 @@ diff --git a/CMakeLists.txt b/CMakeLists.txt
 index 096d31389e..c6e4aabdeb 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -212,26 +212,6 @@
-   message(STATUS "==> Python Virtual Environment detected : ${PYTHON_VENV_PATH}"  "  ==>  "  "Using python command: ${Python3_EXECUTABLE}" )
+@@ -221,25 +221,6 @@
+   message(STATUS "==> Python Virtual Environment detected : ${OMIM_ROOT}/.venv"  "  ==>  "  "Using python command: ${Python3_EXECUTABLE}" )
  endif()
  
 -execute_process(
--    COMMAND ${Python3_EXECUTABLE} -c "import google.protobuf; 
+-    COMMAND ${Python3_EXECUTABLE} -c "import google.protobuf;
 -print(google.protobuf.__version__)"
 -    RESULT_VARIABLE PROTOBUF_CHECK
 -    OUTPUT_VARIABLE PROTOBUF_VERSION
@@ -49,7 +49,6 @@ index 096d31389e..c6e4aabdeb 100644
 -    message(FATAL_ERROR "Python protobuf not found. Run ./configure.sh to provision a local .venv with the correct version (>=3.20, <4.0), or set SKIP_PYTHON_VENV=1 to manage protobuf via your system Python.")
 -endif()
 -
--
- add_subdirectory(libs)
+ find_package(Doxygen OPTIONAL_COMPONENTS dot)
  
- if (PLATFORM_DESKTOP)
+ if(DOXYGEN_FOUND)
