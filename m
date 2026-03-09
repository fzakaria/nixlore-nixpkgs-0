From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.gsl: Propagate libgsl to octave.withPackages environment
Date: Mon, 09 Mar 2026 08:56:01 +0000
Message-ID: <496585.c4022161358@nixpkgs.nixlore.dev>
In-Reply-To: <496585@nixpkgs.nixlore.dev>
References: <496585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496585#issuecomment-4022161358
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KarlJoad I appreciate the effort of the 2nd commit, but unfortunately it doesn't help darwin, and same errors appear. Since this package wasn't updated since 2018, I'd not mind at all marking it as broken on Darwin. Here's what I committed locally (single commit):
```patch
commit 2cdd62904f7ed854507411bcf2abb57153cfe870
Author: Karl Hallsby <karl@hallsby.com>
Date:   Wed Mar 4 09:09:42 2026 -0600

    octavePackages.gsl: Propagate libgsl to octave.withPackages environment
    
    Keep it marked as broken on Darwin due to another Darwin error.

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
```
