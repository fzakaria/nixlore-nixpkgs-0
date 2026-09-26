From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] febio-studio: 2.8 -> 3.2
Date: Sat, 26 Sep 2026 08:09:20 +0000
Message-ID: <567082.patch.a332dc5f1f9c@nixpkgs.nixlore.dev>
In-Reply-To: <567082@nixpkgs.nixlore.dev>
References: <567082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567082/commits/a332dc5f1f9c5ca795715173cd612ff58605b235
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fe/febio-studio/cmake-install.patch       | 11 ++++--
 pkgs/by-name/fe/febio-studio/package.nix      | 37 ++++++++++++++-----
 .../fe/febio-studio/python-guard.patch        | 23 ++++++++++++
 3 files changed, 57 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/fe/febio-studio/python-guard.patch

diff --git a/pkgs/by-name/fe/febio-studio/cmake-install.patch b/pkgs/by-name/fe/febio-studio/cmake-install.patch
index cf7dbf3c031e..793e30b2753c 100644
--- a/pkgs/by-name/fe/febio-studio/cmake-install.patch
+++ b/pkgs/by-name/fe/febio-studio/cmake-install.patch
@@ -1,13 +1,16 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7ad2c68eb2..0e3e978bd9 100644
+index 08d30a4..7df8190 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -449,6 +449,9 @@
- 	set_property(TARGET ${FBS_BIN_NAME} PROPERTY AUTOGEN_BUILD_DIR ${CMAKE_BINARY_DIR}/CMakeFiles/AutoGen/FEBioStudio_autogen)
+@@ -386,6 +386,12 @@ else()
+ 	set_property(TARGET FEBioStudio PROPERTY AUTOGEN_BUILD_DIR ${CMAKE_BINARY_DIR}/CMakeFiles/AutoGen/FEBioStudio_autogen)
  endif()
  
 +include(GNUInstallDirs)
-+install(TARGETS ${FBS_BIN_NAME} BUNDLE DESTINATION Applications)
++install(TARGETS FEBioStudio
++	BUNDLE DESTINATION Applications
++	RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
++	)
 +
  macro(addLib name)
  	add_library(${name} ${HDR_${name}} ${SRC_${name}})
diff --git a/pkgs/by-name/fe/febio-studio/package.nix b/pkgs/by-name/fe/febio-studio/package.nix
index 4e8f0c929665..b0ac775f6445 100644
--- a/pkgs/by-name/fe/febio-studio/package.nix
+++ b/pkgs/by-name/fe/febio-studio/package.nix
@@ -9,7 +9,6 @@
   qt6Packages,
   febio,
   glew,
-  fetchpatch,
   sshSupport ? true,
   openssl,
   libssh,
@@ -19,36 +18,50 @@
   ffmpeg,
   dicomSupport ? false,
   dcmtk,
+  itkSupport ? false,
+  simpleitk,
   withModelRepo ? true,
   withCadFeatures ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "febio-studio";
-  version = "2.8.1";
+  version = "3.2";
 
   src = fetchFromGitHub {
     owner = "febiosoftware";
     repo = "FEBioStudio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ynKo7WK529146Tk//PO5tMsqvfKM4nq3fgPXMGjWwIk=";
+    hash = "sha256-BHbcMxRH5MxcrwQTd353091fFasfUFxhK+dlJiPEIgU=";
   };
 
   patches = [
     ./cmake-install.patch
-    # Fix qt 6.8 compile, can be removed after next release
-    (fetchpatch {
-      url = "https://github.com/febiosoftware/FEBioStudio/commit/15524d958a6f5ef81ccee58b4efa1ea25de91543.patch";
-      hash = "sha256-LRToK1/RQC+bLXgroDTQOV6H8pI+IZ38Y0nsl/Fz1WE=";
-    })
+
+    # PythonRunner.cpp includes pybind11 outside of the #ifdef HAS_PYTHON guard
+    # that every other file in PyLib uses, so it fails to build without Python
+    # support.
+    ./python-guard.patch
   ];
 
   cmakeFlags = [
     (lib.cmakeFeature "Qt_Root" "${qt6Packages.qtbase}")
+    # Required so that Qt6::GuiPrivate, which is linked unconditionally, is
+    # actually looked up by FindDependencies.cmake.
+    (lib.cmakeBool "QT_6_10" (lib.versionAtLeast qt6Packages.qtbase.version "6.10"))
+    # Must be set explicitly: FindDependencies.cmake tests `DEFINED
+    # SimpleITK_FOUND`, which also holds when the find_package() failed, so
+    # USE_ITK would otherwise default to On without SimpleITK present.
+    (lib.cmakeBool "USE_ITK" itkSupport)
   ]
   ++ lib.optional sshSupport "-DUSE_SSH=On"
   ++ lib.optional tetgenSupport "-DUSE_TETGEN=On"
-  ++ lib.optional ffmpegSupport "-DUSE_FFMPEG=On"
+  ++ lib.optionals ffmpegSupport [
+    "-DUSE_FFMPEG=On"
+    # FFmpeg 8 removed avcodec_close(); upstream hides the replacement behind
+    # this flag.
+    (lib.cmakeBool "USE_NEW_FFMPEG" (lib.versionAtLeast ffmpeg.version "8"))
+  ]
   ++ lib.optional dicomSupport "-DUSE_DICOM=On"
   ++ lib.optional withModelRepo "-DMODEL_REPO=On"
   ++ lib.optional withCadFeatures "-DCAD_FEATURES=On";
@@ -56,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    # Provides the qsb shader compiler used by qt_add_shaders()
+    qt6Packages.qtshadertools
     qt6Packages.wrapQtAppsHook
   ];
 
@@ -64,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     glew
     qt6Packages.qtbase
+    qt6Packages.qtshadertools
     febio
   ]
   ++ lib.optionals sshSupport [
@@ -72,7 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional tetgenSupport tetgen
   ++ lib.optional ffmpegSupport ffmpeg
-  ++ lib.optional dicomSupport dcmtk;
+  ++ lib.optional dicomSupport dcmtk
+  ++ lib.optional itkSupport simpleitk;
 
   meta = {
     description = "FEBio Suite Solver";
diff --git a/pkgs/by-name/fe/febio-studio/python-guard.patch b/pkgs/by-name/fe/febio-studio/python-guard.patch
new file mode 100644
index 000000000000..ac9575bb776c
--- /dev/null
+++ b/pkgs/by-name/fe/febio-studio/python-guard.patch
@@ -0,0 +1,23 @@
+diff --git a/PyLib/PythonRunner.cpp b/PyLib/PythonRunner.cpp
+index f4989c6..830a26f 100644
+--- a/PyLib/PythonRunner.cpp
++++ b/PyLib/PythonRunner.cpp
+@@ -23,14 +23,18 @@ AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+ LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
+ OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
+ SOFTWARE.*/
++#ifdef HAS_PYTHON
+ #include <pybind11/pybind11.h>
+ #include <pybind11/embed.h>
++#endif
+ #include "PythonRunner.h"
+ #include "PyFBS.h"
+ #include <algorithm>
+ #include <QCoreApplication>
+ #include <QDir>
++#ifdef HAS_PYTHON
+ namespace py = pybind11;
++#endif
+ 
+ CPythonRunner* CPythonRunner::m_This = nullptr;
+ 
