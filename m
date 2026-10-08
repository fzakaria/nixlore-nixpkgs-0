From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-tile: fix build with newer glibc
Date: Thu, 08 Oct 2026 19:50:29 +0000
Message-ID: <571847.patch.e1fd73e425df@nixpkgs.nixlore.dev>
In-Reply-To: <571847@nixpkgs.nixlore.dev>
References: <571847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571847/commits/e1fd73e425df244b1e5fb921eb4add54dbae8f3b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See comment in patch for details.

Assisted-by: Deepseek V4.1 Flash (Pi)
---
 .../python-modules/cuda-tile/default.nix      |  4 ++++
 .../xla_ffi-include-python-first.patch        | 21 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/cuda-tile/xla_ffi-include-python-first.patch

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 639f44217785..a47e2bbf8fd2 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -46,6 +46,10 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     hash = "sha256-R5V69nJLQ3/1995ezH1/WuueA6cm1vhKZdOECqbwPbU=";
   };
 
+  patches = [
+    ./xla_ffi-include-python-first.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools==80.10.2" "setuptools"
diff --git a/pkgs/development/python-modules/cuda-tile/xla_ffi-include-python-first.patch b/pkgs/development/python-modules/cuda-tile/xla_ffi-include-python-first.patch
new file mode 100644
index 000000000000..dbd23d81d14f
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-tile/xla_ffi-include-python-first.patch
@@ -0,0 +1,21 @@
+Include Python.h before any glibc header in xla_ffi.cpp
+
+g++ defines _GNU_SOURCE, so glibc 2.44's features.h now defines
+_POSIX_C_SOURCE/_XOPEN_SOURCE. xla_ffi.cpp includes c_api.h (-> stdint.h ->
+features.h) before py.h/Python.h, so Python's pyconfig.h then redefines
+those macros, which the project's -Werror turns into a build failure.
+
+Include Python.h first so pyconfig.h sets the macros before features.h,
+which #undefs before redefining them.
+
+--- a/cext/xla_ffi.cpp
++++ b/cext/xla_ffi.cpp
+@@ -2,6 +2,8 @@
+ //
+ // SPDX-License-Identifier: Apache-2.0
+ 
++#include <Python.h>
++
+ #ifdef _WIN32
+ 
+ #include "xla/ffi/api/c_api.h"
