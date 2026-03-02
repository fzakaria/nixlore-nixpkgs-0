From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] octavePackages.gsl: mark as broken
Date: Mon, 02 Mar 2026 21:57:12 +0000
Message-ID: <495985.patch.912afa319f5d@nixpkgs.nixlore.dev>
In-Reply-To: <495985@nixpkgs.nixlore.dev>
References: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985/commits/912afa319f5d05a884be4aa7d6204b4eff874599
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/gsl/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/octave-modules/gsl/default.nix b/pkgs/development/octave-modules/gsl/default.nix
index b01509fb2294..41aee3c2eb58 100644
--- a/pkgs/development/octave-modules/gsl/default.nix
+++ b/pkgs/development/octave-modules/gsl/default.nix
@@ -1,6 +1,5 @@
 {
   buildOctavePackage,
-  stdenv,
   lib,
   fetchurl,
   gsl,
@@ -24,8 +23,8 @@ buildOctavePackage rec {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ KarlJoad ];
     description = "Octave bindings to the GNU Scientific Library";
-    # error: use of undeclared identifier 'feval'; did you mean 'octave::feval'?
-    # error: no member named 'is_real_type' in 'octave_value'
-    broken = stdenv.hostPlatform.isDarwin;
+    # When used in an `octave.withPackages` environment, octave fails to find
+    # libgsl.so from some reason.
+    broken = true;
   };
 }
