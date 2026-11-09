From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lcov: 2.4 -> 2.6
Date: Mon, 09 Nov 2026 06:02:34 +0000
Message-ID: <585275.patch.06736b8f34b5@nixpkgs.nixlore.dev>
In-Reply-To: <585275@nixpkgs.nixlore.dev>
References: <585275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585275/commits/06736b8f34b55bbf34b2327ccff3e76de2e102d8
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/lc/lcov/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lc/lcov/package.nix b/pkgs/by-name/lc/lcov/package.nix
index 4e2401f6de98..048b75f4f2bf 100644
--- a/pkgs/by-name/lc/lcov/package.nix
+++ b/pkgs/by-name/lc/lcov/package.nix
@@ -23,18 +23,23 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lcov";
-  version = "2.4";
+  version = "2.6";
 
   src = fetchFromGitHub {
     owner = "linux-test-project";
     repo = "lcov";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fGuOqo8Bj1kDxx7Isu3aaAIBDjoMBr7WuZ+tlErjR4Y=";
+    hash = "sha256-RPReVaxL8Ug+Vu7DE0yF5wtwgcxzzfxMNPXMO6ye68c=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     perl
+    # builds the man pages and HTML documentation
+    (python3.withPackages (ps: [
+      ps.sphinx
+      ps.sphinx-rtd-theme
+    ]))
   ];
 
   buildInputs = [
@@ -51,11 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preBuild = ''
+    # the build of the XS extension loads lcovutil.pm
+    export PERL5LIB="${perlPackages.makeFullPerlPath perlDeps}"
     patchShebangs --build bin/{fix.pl,get_version.sh} tests/*/*
   '';
 
   postInstall = ''
-    for f in "$out"/bin/{gen*,lcov,llvm2lcov,perl2lcov}; do
+    for f in "$out"/bin/{gen*,html2lcov,jacoco2lcov,lcov,llvm2lcov,perl2lcov}; do
       wrapProgram "$f" --set PERL5LIB ${perlPackages.makeFullPerlPath perlDeps}
     done
   '';
@@ -82,5 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     maintainers = [ ];
     platforms = lib.platforms.all;
+    mainProgram = "lcov";
   };
 })
