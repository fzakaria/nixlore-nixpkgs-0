From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pybind11: fix cross compilation when using find_package(Python3)
Date: Mon, 26 Oct 2026 14:07:25 +0000
Message-ID: <579238.patch.fc99a008abdf@nixpkgs.nixlore.dev>
In-Reply-To: <579238@nixpkgs.nixlore.dev>
References: <579238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579238/commits/fc99a008abdfd8747d1f9b776b5e13d175a0dc49
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybind11/setup-hook.sh     | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/setup-hook.sh b/pkgs/development/python-modules/pybind11/setup-hook.sh
index a86eed36f1ec..f0d4375146c4 100644
--- a/pkgs/development/python-modules/pybind11/setup-hook.sh
+++ b/pkgs/development/python-modules/pybind11/setup-hook.sh
@@ -1,12 +1,11 @@
 # Tell the pybind11 CMake module where to find host platform Python. This is
 # required when cross-compiling.
-pybind11CMakeFlags () {
-  cmakeFlagsArray+=(
-    '-DPYBIND11_PYTHONLIBS_OVERWRITE=OFF'
-    '-DPYTHON_EXECUTABLE=@pythonInterpreter@'
-    '-DPYTHON_INCLUDE_DIR=@pythonIncludeDir@'
-    '-DPYTHON_SITE_PACKAGES=@pythonSitePackages@'
-  )
-}
-
-preConfigureHooks+=(pybind11CMakeFlags)
+prependToVar cmakeFlags \
+  '-DPYBIND11_PYTHONLIBS_OVERWRITE=OFF' \
+  '-DPYTHON_EXECUTABLE=@pythonInterpreter@' \
+  '-DPYTHON_INCLUDE_DIR=@pythonIncludeDir@' \
+  '-DPYTHON_SITE_PACKAGES=@pythonSitePackages@' \
+  '-DPython_INCLUDE_DIR=@pythonIncludeDir@' \
+  '-DPython3_INCLUDE_DIR=@pythonIncludeDir@' \
+  '-DPython_EXECUTABLE=@pythonInterpreter@' \
+  '-DPython3_EXECUTABLE=@pythonInterpreter@'
