From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffe: fix build with cmake 4
Date: Thu, 23 Oct 2025 23:42:32 +0000
Message-ID: <455066.patch.366d65722acf@nixpkgs.nixlore.dev>
In-Reply-To: <455066@nixpkgs.nixlore.dev>
References: <455066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455066/commits/366d65722acf7c1b596d5bd00e0e81a4c3f9a38d
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../math/caffe/cmake-minimum-required.patch        | 10 ++++++++++
 pkgs/applications/science/math/caffe/default.nix   |  2 ++
 .../math/caffe/random-shuffle-includes.patch       | 14 ++++++++++++++
 3 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/science/math/caffe/cmake-minimum-required.patch
 create mode 100644 pkgs/applications/science/math/caffe/random-shuffle-includes.patch

diff --git a/pkgs/applications/science/math/caffe/cmake-minimum-required.patch b/pkgs/applications/science/math/caffe/cmake-minimum-required.patch
new file mode 100644
index 000000000000..218196a65a7b
--- /dev/null
+++ b/pkgs/applications/science/math/caffe/cmake-minimum-required.patch
@@ -0,0 +1,10 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 08f56a33..c5291fd7 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 2.8.7)
++cmake_minimum_required(VERSION 3.10)
+ if(POLICY CMP0046)
+   cmake_policy(SET CMP0046 NEW)
+ endif()
diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
index a022fcd8e1dd..46f792e67ec5 100644
--- a/pkgs/applications/science/math/caffe/default.nix
+++ b/pkgs/applications/science/math/caffe/default.nix
@@ -112,9 +112,11 @@ stdenv.mkDerivation rec {
   propagatedBuildOutputs = [ ]; # otherwise propagates out -> bin cycle
 
   patches = [
+    ./cmake-minimum-required.patch
     ./darwin.patch
     ./glog-cmake.patch
     ./random-shuffle.patch
+    ./random-shuffle-includes.patch
     (fetchpatch {
       name = "support-opencv4";
       url = "https://github.com/BVLC/caffe/pull/6638/commits/0a04cc2ccd37ba36843c18fea2d5cbae6e7dd2b5.patch";
diff --git a/pkgs/applications/science/math/caffe/random-shuffle-includes.patch b/pkgs/applications/science/math/caffe/random-shuffle-includes.patch
new file mode 100644
index 000000000000..bfc1f4e459e9
--- /dev/null
+++ b/pkgs/applications/science/math/caffe/random-shuffle-includes.patch
@@ -0,0 +1,14 @@
+diff --git a/src/caffe/layers/hdf5_data_layer.cpp b/src/caffe/layers/hdf5_data_layer.cpp
+index 01213691..f42e7bea 100644
+--- a/src/caffe/layers/hdf5_data_layer.cpp
++++ b/src/caffe/layers/hdf5_data_layer.cpp
+@@ -6,7 +6,9 @@ TODO:
+   :: don't forget to update hdf5_daa_layer.cu accordingly
+ - add ability to shuffle filenames if flag is set
+ */
++#include <algorithm>
+ #include <fstream>  // NOLINT(readability/streams)
++#include <random>
+ #include <string>
+ #include <vector>
+ 
