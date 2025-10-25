From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilinos: 12.12.1 -> 16.1.0
Date: Sat, 25 Oct 2025 22:27:15 +0000
Message-ID: <455656.patch.5d528a08e7f2@nixpkgs.nixlore.dev>
In-Reply-To: <455656@nixpkgs.nixlore.dev>
References: <455656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455656/commits/5d528a08e7f2e8b2079dfe7f6eb7cf3d4e75c57a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trilinos/Trilinos/compare/trilinos-release-12-12-1...trilinos-release-16-1-0
---
 pkgs/by-name/tr/trilinos/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tr/trilinos/package.nix b/pkgs/by-name/tr/trilinos/package.nix
index 45331a18cc98..062ed1ef2561 100644
--- a/pkgs/by-name/tr/trilinos/package.nix
+++ b/pkgs/by-name/tr/trilinos/package.nix
@@ -60,15 +60,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "trilinos";
-  # Xyce 7.4 requires version 12.12.1
-  # nixpkgs-update: no auto update
-  version = "12.12.1";
+  version = "16.1.0";
 
   src = fetchFromGitHub {
     owner = "trilinos";
     repo = "Trilinos";
     tag = "trilinos-release-${lib.replaceStrings [ "." ] [ "-" ] version}";
-    sha256 = "sha256-Nqjr7RAlUHm6vs87a1P84Y7BIZEL0Vs/A1Z6dykfv+o=";
+    hash = "sha256-9Yn79kt7JHS30lc+qImSbLOU3Cdb87S3xmlm3v9G1uo=";
   };
 
   nativeBuildInputs = [
@@ -95,11 +93,6 @@ stdenv.mkDerivation rec {
         cmakeFlagsArray+=(${flagsBase})
       '';
 
-  postInstall = ''
-    # remove dangling symlink
-    rm $out/lib/cmake/tribits/doc/developers_guide/TribitsBuildReference.html
-  '';
-
   passthru = {
     inherit withMPI;
   };
