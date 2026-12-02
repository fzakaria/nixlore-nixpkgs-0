From: "Kira Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.casatools: 6.7.5.18 -> 6.7.6.14
Date: Wed, 02 Dec 2026 21:07:33 +0000
Message-ID: <596804.patch.36f93c3d75b5@nixpkgs.nixlore.dev>
In-Reply-To: <596804@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804/commits/36f93c3d75b58b7888b935704599c99574436d9e
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump standard to C++20, fix std::accumulate lambdas, fix SWIG typemaps.

Changelog: https://casadocs.readthedocs.io/en/v6.7.6/notebooks/introduction.html#Release-Notes
Assisted-by: Claude Code (claude-opus-5-5)
---
 ...unting_iterator-equality-with-libcxx.patch | 17 ++++++++
 ...Fix-std-accumulate-lambdas-for-C++20.patch | 34 ++++++++++++++++
 .../python-modules/casatools/default.nix      | 40 +++++++++++++++----
 3 files changed, 83 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/casatools/Fix-counting_iterator-equality-with-libcxx.patch
 create mode 100644 pkgs/development/python-modules/casatools/Fix-std-accumulate-lambdas-for-C++20.patch

diff --git a/pkgs/development/python-modules/casatools/Fix-counting_iterator-equality-with-libcxx.patch b/pkgs/development/python-modules/casatools/Fix-counting_iterator-equality-with-libcxx.patch
new file mode 100644
index 000000000000..195805bf0e2f
--- /dev/null
+++ b/pkgs/development/python-modules/casatools/Fix-counting_iterator-equality-with-libcxx.patch
@@ -0,0 +1,17 @@
+Subject: Fix counting_iterator equality with libc++
+
+libc++ compares iterator ranges with operator==, which counting_iterator
+does not define. Add it, and make both comparisons const.
+---
+--- a/src/tools/msmetadata/msmetadata_cmpt.cc
++++ b/src/tools/msmetadata/msmetadata_cmpt.cc
+@@ -81,7 +81,8 @@
+ namespace casac {
+
+ template<class T> struct counting_iterator : public std::iterator<std::input_iterator_tag, T> {
+-    bool operator!=(const counting_iterator &other) { return val != other.val; }
++    bool operator==(const counting_iterator &other) const { return val == other.val; }
++    bool operator!=(const counting_iterator &other) const { return val != other.val; }
+     T operator*( ) { return val; }
+     void operator++( ) { ++val; }
+     counting_iterator( T v ) : val(v) { }
diff --git a/pkgs/development/python-modules/casatools/Fix-std-accumulate-lambdas-for-C++20.patch b/pkgs/development/python-modules/casatools/Fix-std-accumulate-lambdas-for-C++20.patch
new file mode 100644
index 000000000000..1e62c3309350
--- /dev/null
+++ b/pkgs/development/python-modules/casatools/Fix-std-accumulate-lambdas-for-C++20.patch
@@ -0,0 +1,34 @@
+Subject: Fix std::accumulate lambdas for C++20
+
+Since C++20, std::accumulate passes the accumulator as an rvalue, which
+cannot bind to a non-const lvalue reference. Take it by value instead.
+---
+--- a/src/tools/sdm/BdFlagger.inc
++++ b/src/tools/sdm/BdFlagger.inc
+@@ -1379,7 +1379,7 @@
+             //hack04 hack04_instance(antennas);
+             //for_each(antennaTags.begin(), antennaTags.end(), hack04_instance);
+             vector<string> antennas = accumulate( antennaTags.begin(), antennaTags.end(), vector<string>( ),
+-                                                  []( vector<string> &acc, const Tag &tag ) {
++                                                  []( vector<string> acc, const Tag &tag ) {
+                                                       acc.push_back(tag.toString( ));
+                                                       return acc;
+                                                   });
+@@ -1389,7 +1389,7 @@
+             //hack03 hack03_instance(ddT,ddRs);
+             //for_each(dataDescriptionTags.begin(), dataDescriptionTags.end(), hack03_instance);
+             vector<DataDescriptionRow*> ddRs = accumulate( dataDescriptionTags.begin(), dataDescriptionTags.end(), vector<DataDescriptionRow *>( ),
+-                                                           [&]( vector<DataDescriptionRow *> &acc, const Tag &tag ) {
++                                                           [&]( vector<DataDescriptionRow *> acc, const Tag &tag ) {
+                                                                acc.push_back( ddT.getRowByKey(tag) );
+                                                                return acc;
+                                                            });
+@@ -1402,7 +1402,7 @@
+             //     ddRs.end(),
+             //     hack05_instance);
+             vector<pair<string, string> > dataDescriptions = accumulate( ddRs.begin(), ddRs.end(), vector<pair<string, string> >( ),
+-                                                                         []( vector<pair<string,string> > &acc, const DataDescriptionRow *row ) {
++                                                                         []( vector<pair<string,string> > acc, const DataDescriptionRow *row ) {
+                                                                              acc.push_back(make_pair(row->getSpectralWindowId( ).toString( ),row->getPolOrHoloId( ).toString( )));
+                                                                              return acc;
+                                                                          });
diff --git a/pkgs/development/python-modules/casatools/default.nix b/pkgs/development/python-modules/casatools/default.nix
index 868891e5dc4a..0e65b917466a 100644
--- a/pkgs/development/python-modules/casatools/default.nix
+++ b/pkgs/development/python-modules/casatools/default.nix
@@ -16,8 +16,6 @@
   gfortran,
   jdk,
   setuptools,
-  wheel,
-  build,
   numpy,
   casaconfig,
   casacpp,
@@ -27,18 +25,25 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "casatools";
-  version = "6.7.5.18";
+  version = "6.7.6.14";
+  pyproject = true;
 
   src = fetchgit {
     url = "https://open-bitbucket.nrao.edu/scm/casa/casa6.git";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-75oIlaNAyu70KWSjz38LoYAvV7RJgzH/X9uBnGpriF4=";
+    hash = "sha256-ZMcowd7EqP5CO6JNbvbOZ3X9boPKKMUwRL2RBCHTo34=";
     fetchSubmodules = false;
   };
 
   sourceRoot = "${finalAttrs.src.name}/casatools";
 
-  format = "pyproject";
+  patches = [
+    # std::accumulate passes the accumulator as an rvalue since C++20
+    ./Fix-std-accumulate-lambdas-for-C++20.patch
+    # Fix darwin (libc++) build
+    #   error: invalid operands to binary expression ('casac::counting_iterator<int>' and 'casac::counting_iterator<int>')
+    ./Fix-counting_iterator-equality-with-libcxx.patch
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -49,9 +54,11 @@ buildPythonPackage (finalAttrs: {
     gfortran
     jdk
     grpc
+  ];
+
+  build-system = [
     setuptools
-    wheel
-    build
+    numpy
   ];
 
   dontConfigure = true;
@@ -62,7 +69,7 @@ buildPythonPackage (finalAttrs: {
     readline
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     casaconfig
   ];
@@ -79,6 +86,23 @@ buildPythonPackage (finalAttrs: {
     cp ${finalAttrs.xml_jar} scripts/java/${finalAttrs.jarName}
     echo "${finalAttrs.version} ${finalAttrs.version}" > version.txt
     sed -i 's/def compute_version():/def compute_version():\n    return "${finalAttrs.version}"\ndef _compute_version_orig():/' setup.py
+
+    # casacpp's protobuf/grpc headers pull in abseil, which requires C++20
+    substituteInPlace src/code/CMakeLists.txt src/tools/CMakeLists.txt \
+      --replace-fail 'set(CMAKE_CXX_STANDARD 17)' 'set(CMAKE_CXX_STANDARD 20)' \
+      --replace-fail '-std=c++17' '-std=c++20'
+
+    # SWIG >= 4.3 no longer aliases PyString_*/PyInt_*, so replace with the Python 3 C API equivalents
+    substituteInPlace binding/include/casa_typemaps.i \
+      --replace-fail 'PyString_Check' 'PyBytes_Check' \
+      --replace-fail 'PyString_AsString' 'PyBytes_AsString' \
+      --replace-fail 'PyInt_Check' 'PyLong_Check' \
+      --replace-fail 'PyInt_AsLong' 'PyLong_AsLong'
+
+    # On darwin, setup.py bundles gfortran's libgcc into the wheel, which fails with the Nix gfortran
+    # wrapper; the libraries already link the gfortran runtime from the store
+    substituteInPlace setup.py \
+      --replace-fail 'copy_tree(gcc_dir, casac_lib_dir)' 'pass'
   '';
 
   # Tests require a full CASA data directory and network access
