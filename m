From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tamarin-prover:_1.10.0_=E2=86=92_1.12.0?=
Date: Mon, 16 Mar 2026 15:03:11 +0000
Message-ID: <500421.patch.641aba42edfa@nixpkgs.nixlore.dev>
In-Reply-To: <500421@nixpkgs.nixlore.dev>
References: <500421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500421/commits/641aba42edfa8b52419285cfec84a92fcd197b44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3223d46339cdde2536a9f871650746ae025911b)
---
 .../science/logic/tamarin-prover/default.nix  | 37 ++++++++++++-------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/science/logic/tamarin-prover/default.nix b/pkgs/applications/science/logic/tamarin-prover/default.nix
index 889613593601..d26ca2578397 100644
--- a/pkgs/applications/science/logic/tamarin-prover/default.nix
+++ b/pkgs/applications/science/logic/tamarin-prover/default.nix
@@ -6,21 +6,21 @@
   # the following are non-haskell dependencies
   makeWrapper,
   which,
+  buildNpmPackage,
   maude,
   graphviz,
   glibcLocales,
-  fetchpatch,
 }:
 
 let
   inherit (haskellPackages) mkDerivation;
 
-  version = "1.10.0";
+  version = "1.12.0";
   src = fetchFromGitHub {
     owner = "tamarin-prover";
     repo = "tamarin-prover";
-    rev = version;
-    hash = "sha256-v1BruU2p/Sg/g7b9a+QRza46bD7PkMtsGq82qFaNhpI=";
+    tag = version;
+    hash = "sha256-yXJIJENygr/lmkrVap4ohb8Pua4kri+yaD/Dy0Hpwn4=";
   };
 
   # tamarin has its own dependencies, but they're kept inside the repo,
@@ -141,6 +141,20 @@ let
     }
   );
 
+  tamarin-frontend = buildNpmPackage {
+    pname = "tamarin-frontend";
+    inherit version src;
+
+    sourceRoot = "source/frontend";
+
+    npmDepsHash = "sha256-GJiOCyTUfseZXd5WU018MKjxvrc+UOr7l7ZZSpzCS54=";
+
+    installPhase = ''
+      mkdir -p $out
+      cp dist/* $out/
+    '';
+  };
+
 in
 mkDerivation (
   common "tamarin-prover" src
@@ -148,21 +162,16 @@ mkDerivation (
     isLibrary = false;
     isExecutable = true;
 
-    patches = [
-      # Allows tamarin-prover to run with Maude 3.5.1
-      # This should be removed on the next release
-      (fetchpatch {
-        url = "https://github.com/tamarin-prover/tamarin-prover/commit/1a41b507e7f60d081d8c91cd465386d57f814f11.patch";
-        includes = [ "src/Main/Console.hs" ];
-        hash = "sha256-X8qhscwy+efATrl3rLtn0Xi9M5a2CsFrjBbiqvVRtSE=";
-      })
-    ];
-
     # strip out unneeded deps manually
     doHaddock = false;
     enableSharedExecutables = false;
     postFixup = "rm -rf $out/lib $out/nix-support $out/share/doc";
 
+    preBuild = ''
+      cp ${tamarin-frontend}/*.js data/js/
+      cp ${tamarin-frontend}/*.css data/css/
+    '';
+
     # wrap the prover to be sure it can find maude, sapic, etc
     executableToolDepends = [
       makeWrapper
