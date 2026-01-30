From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.nanoeigenpy: fix CUDA-enabled CHOLMOD builds
Date: Fri, 30 Jan 2026 01:42:40 +0000
Message-ID: <485208.patch.619d43708b4e@nixpkgs.nixlore.dev>
In-Reply-To: <485208@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208/commits/619d43708b4e0f6097ee65af6d6e85e1c9ae44e9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include cholmod.h before Eigen 3.4 wraps it in extern "C", preserving
C++ linkage for the CUDA headers. CHOLMOD already provides its own C
linkage guards.

Validated Python 3.13 and 3.14 with CUDA enabled and Python 3.14 on
aarch64-linux without CUDA; all 30 package checks passed in each build.

Assisted-by: Codex (GPT-6)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../nanoeigenpy/cholmod-cuda-include.patch    | 26 +++++++++++++++++++
 .../python-modules/nanoeigenpy/default.nix    |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/nanoeigenpy/cholmod-cuda-include.patch

diff --git a/pkgs/development/python-modules/nanoeigenpy/cholmod-cuda-include.patch b/pkgs/development/python-modules/nanoeigenpy/cholmod-cuda-include.patch
new file mode 100644
index 000000000000..f41428ccf7ca
--- /dev/null
+++ b/pkgs/development/python-modules/nanoeigenpy/cholmod-cuda-include.patch
@@ -0,0 +1,26 @@
+Load CHOLMOD before unpatched Eigen 3.4's extern "C" wrapper so that the CUDA
+C++ declarations retain C++ linkage. CHOLMOD supplies its own C linkage
+guards. Eigen removed the redundant wrapper upstream:
+https://gitlab.com/libeigen/eigen/-/merge_requests/1561
+
+nanoeigenpy also uses this include order in its unmerged CMake refactor:
+https://github.com/Simple-Robotics/nanoeigenpy/pull/40
+https://github.com/Simple-Robotics/nanoeigenpy/commit/f61c95eb50937672c648822b517ba1bb99476ab8
+That commit changes fwd.hpp and relies on feature definitions from the
+refactor. This workaround applies the same include order at the CHOLMOD
+binding header, retaining compatibility with nanoeigenpy 0.5.0.
+
+diff --git a/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-base.hpp b/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-base.hpp
+--- a/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-base.hpp
++++ b/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-base.hpp
+@@ -4,6 +4,10 @@
+ 
+ #include "nanoeigenpy/fwd.hpp"
+ #include "nanoeigenpy/decompositions/sparse/sparse-solver-base.hpp"
++// Eigen 3.4 includes cholmod.h inside extern "C". Load its CUDA C++ headers
++// before entering that block.
++#include <cholmod.h>
++
+ #include <Eigen/CholmodSupport>
+ 
+ namespace nanoeigenpy {
diff --git a/pkgs/development/python-modules/nanoeigenpy/default.nix b/pkgs/development/python-modules/nanoeigenpy/default.nix
index 3c521499d5f5..f22c0e8943cf 100644
--- a/pkgs/development/python-modules/nanoeigenpy/default.nix
+++ b/pkgs/development/python-modules/nanoeigenpy/default.nix
@@ -33,6 +33,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-FWNIZFzY7BXC3vQKsIUFIJr3dQ8V1+OOmt5mKQP9/3M=";
   };
 
+  patches = [ ./cholmod-cuda-include.patch ];
+
   # Fix:
   # > PermissionError: [Errno 13] Permission denied:
   # > '/nix/store/…-python3-3.12.9/lib/python3.12/site-packages/nanoeigenpy.pyi'
