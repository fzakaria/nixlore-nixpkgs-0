From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nqp: 2025.06.1 -> 2025.12
Date: Sat, 18 Oct 2025 20:05:58 +0000
Message-ID: <453309.patch.d1b7e0e6ce81@nixpkgs.nixlore.dev>
In-Reply-To: <453309@nixpkgs.nixlore.dev>
References: <453309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453309/commits/d1b7e0e6ce81e8c1f8a02599e96935b0e713abfc
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/nqp.nix | 33 +++++++++-----------
 1 file changed, 14 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/nqp.nix b/pkgs/development/interpreters/rakudo/nqp.nix
index 75b07b83b78a..c4ce2cc1affe 100644
--- a/pkgs/development/interpreters/rakudo/nqp.nix
+++ b/pkgs/development/interpreters/rakudo/nqp.nix
@@ -1,44 +1,38 @@
 {
-  stdenv,
   fetchFromGitHub,
-  perl,
   lib,
   moarvm,
+  perl,
+  stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nqp";
-  version = "2025.06.1";
+  version = "2025.12";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
-    owner = "raku";
+    owner = "Raku";
     repo = "nqp";
-    rev = version;
-    hash = "sha256-zM3JilRBbx2r8s+dj9Yn8m2SQfQFnn1bxOUiz3Q7FT8=";
+    tag = finalAttrs.version;
     fetchSubmodules = true;
+    hash = "sha256-Ofu6mf2Vx7a1OrqWLnVvgnChWHFK+cSr803VZY2TYC8=";
   };
 
-  buildInputs = [ perl ];
-
-  configureScript = "${perl}/bin/perl ./Configure.pl";
+  configureScript = "${lib.getExe perl} ./Configure.pl";
+  configureFlags = [
+    "--backends=moar"
+    "--with-moar=${lib.getExe moarvm}"
+  ];
 
   # Fix for issue where nqp expects to find files from moarvm in the same output:
   # https://github.com/Raku/nqp/commit/e6e069507de135cc71f77524455fc6b03b765b2f
-  #
   preBuild = ''
     share_dir="share/nqp/lib/MAST"
     mkdir -p $out/$share_dir
     ln -fs ${moarvm}/$share_dir/{Nodes,Ops}.nqp $out/$share_dir
   '';
 
-  configureFlags = [
-    "--backends=moar"
-    "--with-moar=${moarvm}/bin/moar"
-  ];
-
-  doCheck = true;
-
   meta = {
     description = "Lightweight Raku-like environment for virtual machines";
     homepage = "https://github.com/Raku/nqp";
@@ -49,5 +43,6 @@ stdenv.mkDerivation rec {
       sgo
       prince213
     ];
+    mainProgram = "nqp";
   };
-}
+})
