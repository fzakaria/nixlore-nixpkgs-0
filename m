From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipy: use Accelerate on darwin
Date: Thu, 23 Oct 2025 23:06:15 +0000
Message-ID: <455057.patch.06b851dec850@nixpkgs.nixlore.dev>
In-Reply-To: <455057@nixpkgs.nixlore.dev>
References: <455057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455057/commits/06b851dec8507f0680dd1077965ca979bd3923d7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that target sdk is 14.4, scipy can be built using native Accelerate
implementation of blas.
---
 pkgs/development/python-modules/scipy/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 663389069579..b5b57b744852 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -127,13 +127,15 @@ buildPythonPackage {
   ];
 
   buildInputs = [
-    blas
-    lapack
     pybind11
     pooch
     xsimd
     boost188
     qhull
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    blas
+    lapack
   ];
 
   dependencies = [ numpy ];
@@ -183,13 +185,15 @@ buildPythonPackage {
   ));
 
   mesonFlags = [
-    "-Dblas=${blas.pname}"
-    "-Dlapack=${lapack.pname}"
+    "-Dblas=${if stdenv.hostPlatform.isDarwin then "accelerate" else blas.pname}"
     # We always run what's necessary for cross compilation, which is passing to
     # meson the proper cross compilation related arguments. See also:
     # https://docs.scipy.org/doc/scipy/building/cross_compilation.html
     "--cross-file=${crossFileScipy}"
     "-Duse-system-libraries=all"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "-Dlapack=${lapack.pname}"
   ];
 
   # disable stackprotector on aarch64-darwin for now
