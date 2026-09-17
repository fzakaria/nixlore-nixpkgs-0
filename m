From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] octave: use lib functions for configureFlags
Date: Thu, 17 Sep 2026 12:05:46 +0000
Message-ID: <564194.patch.76657f958436@nixpkgs.nixlore.dev>
In-Reply-To: <564194@nixpkgs.nixlore.dev>
References: <564194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564194/commits/76657f9584364e55f1bf07d46a282995ad0925c4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index ead5284f6bde..4a1ceb403973 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -193,13 +193,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   configureFlags = [
-    "--with-blas=blas"
-    "--with-lapack=lapack"
-    (if use64BitIdx then "--enable-64" else "--disable-64")
+    (lib.withFeatureAs true "blas" "blas")
+    (lib.withFeatureAs true "lapack" "lapack")
+    (lib.enableFeature use64BitIdx "64")
+    (lib.enableFeature enableReadline "readline")
+    (lib.withFeatureAs enableQt "qt" (lib.versions.major qt6Packages.qtbase.version))
   ]
-  ++ lib.optionals enableReadline [ "--enable-readline" ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--with-x=no" ]
-  ++ lib.optionals enableQt [ "--with-qt=6" ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--with-x=no" ];
 
   # Keep a copy of the octave tests detailed results in the output
   # derivation, because someone may care
