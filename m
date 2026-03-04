From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.gsl: Propagate libgsl to octave.withPackages environment
Date: Wed, 04 Mar 2026 15:13:42 +0000
Message-ID: <496585.patch.5a0c56122080@nixpkgs.nixlore.dev>
In-Reply-To: <496585@nixpkgs.nixlore.dev>
References: <496585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496585/commits/5a0c5612208083286c702ce999b2f5e79f0aca06
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark gsl as broken on darwin
---
 pkgs/development/octave-modules/gsl/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/octave-modules/gsl/default.nix b/pkgs/development/octave-modules/gsl/default.nix
index 41aee3c2eb58..c7bbf114606f 100644
--- a/pkgs/development/octave-modules/gsl/default.nix
+++ b/pkgs/development/octave-modules/gsl/default.nix
@@ -1,5 +1,6 @@
 {
   buildOctavePackage,
+  stdenv,
   lib,
   fetchurl,
   gsl,
@@ -14,7 +15,7 @@ buildOctavePackage rec {
     sha256 = "1lvfxbqmw8h1nlrxmvrl6j4xffmbzxfhdpxz3vrc6lg2g4jwaa6h";
   };
 
-  buildInputs = [
+  propagatedBuildInputs = [
     gsl
   ];
 
@@ -23,8 +24,9 @@ buildOctavePackage rec {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ KarlJoad ];
     description = "Octave bindings to the GNU Scientific Library";
-    # When used in an `octave.withPackages` environment, octave fails to find
-    # libgsl.so from some reason.
-    broken = true;
+    # gsl_sf.cc:1782:11: error: no member named 'is_real_type' in 'octave_value'
+    #  1782 |     if (! ISREAL(args(i)))
+    #       |           ^~~~~~~~~~~~~~~
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
