From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 11:50:22 +0000
Message-ID: <545925.patch.b0f74eada7f9@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925/commits/b0f74eada7f9480c235b9e62cc37bfa88a9398a1
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #541155 disabled `ntl` threading on Darwin to bypass a compilation failure, the sage tests started
failing with segfaults caused by with-threading and without-threading `ntl` assumptions present in the
graph of libraries installed by the build. This change ensures that all dependencies that link against
`ntl` use the same copy, that is, the no-threading copy on Darwin.

With these change the tests now pass.
---
 pkgs/by-name/sa/sage/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
index 54d5323a1712..00aae75a5a86 100644
--- a/pkgs/by-name/sa/sage/package.nix
+++ b/pkgs/by-name/sa/sage/package.nix
@@ -30,6 +30,7 @@ let
         # `sagelib`, i.e. all of sage except some wrappers and runtime dependencies
         sagelib = self.callPackage ./sagelib.nix {
           inherit flint;
+          inherit eclib;
           inherit ntl;
           inherit sage-src env-locations singular;
           inherit (maxima) lisp-compiler;
@@ -92,6 +93,8 @@ let
       python3
       singular
       palp
+      eclib
+      giac
       flint
       ntl
       pythonEnv
@@ -108,6 +111,8 @@ let
   # sagelib with added wrappers and a dependency on sage-tests to make sure thet tests were run.
   sage-with-env = callPackage ./sage-with-env.nix {
     inherit python3 pythonEnv;
+    inherit eclib;
+    inherit giac;
     inherit ntl;
     inherit sage-env;
     inherit singular maxima;
@@ -157,7 +162,7 @@ let
       extraLibs = pythonRuntimeDeps;
     }; # make the libs accessible
 
-  singular = pkgs.singular.override { inherit flint; };
+  singular = pkgs.singular.override { inherit flint ntl; };
 
   maxima = pkgs.maxima-ecl.override {
     lisp-compiler = pkgs.ecl.override {
@@ -179,7 +184,18 @@ let
   # openblas instead of openblasCompat. Apparently other packages somehow use flints
   # blas when it is available. Alternative would be to override flint to use
   # openblasCompat.
-  flint = pkgs.flint.override { withBlas = false; };
+  flint = pkgs.flint.override {
+    inherit ntl;
+    withBlas = false;
+  };
+
+  eclib = pkgs.eclib.override {
+    inherit ntl;
+  };
+
+  giac = pkgs.giac.override {
+    inherit ntl;
+  };
 
   # Multiple palp dimensions need to be available and sage expects them all to be
   # in the same folder.
