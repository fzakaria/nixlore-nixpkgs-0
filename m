From: "Robin Heggelund Hansen" <git@heghan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gren: 0.6.2 -> 0.6.3
Date: Wed, 10 Sep 2025 07:37:48 +0000
Message-ID: <441698.patch.a56e6b93f1e7@nixpkgs.nixlore.dev>
In-Reply-To: <441698@nixpkgs.nixlore.dev>
References: <441698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441698/commits/a56e6b93f1e72f6ecf2f28e5aae8a1c0f7eb3008
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gren/generated-backend-package.nix |  6 +++---
 pkgs/by-name/gr/gren/package.nix                   | 13 +++++--------
 2 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gr/gren/generated-backend-package.nix b/pkgs/by-name/gr/gren/generated-backend-package.nix
index b3fdc1c49d84..beb2637e5390 100644
--- a/pkgs/by-name/gr/gren/generated-backend-package.nix
+++ b/pkgs/by-name/gr/gren/generated-backend-package.nix
@@ -29,11 +29,11 @@
 }:
 mkDerivation {
   pname = "gren";
-  version = "0.6.2";
+  version = "0.6.3";
   src = fetchgit {
     url = "https://github.com/gren-lang/compiler.git";
-    sha256 = "1c0fcdc87nmm26hk6c1k4djdk7ld9488fldx8mhwayqfsx0v2d3x";
-    rev = "0343e77040f97864e5eb9790dd9ba0bb5fe1d6ee";
+    sha256 = "0p93wamff539pb242lib2wyfr6alqz96rpyh9xb0a61ix0j3miiz";
+    rev = "54277a25d47b5c20816550ff6deab89026797526";
     fetchSubmodules = true;
   };
   isLibrary = false;
diff --git a/pkgs/by-name/gr/gren/package.nix b/pkgs/by-name/gr/gren/package.nix
index bd04a32e701f..d7e41e12eab3 100644
--- a/pkgs/by-name/gr/gren/package.nix
+++ b/pkgs/by-name/gr/gren/package.nix
@@ -11,22 +11,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gren";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "gren-lang";
     repo = "compiler";
     tag = finalAttrs.version;
-    hash = "sha256-fTSxQdcOe8VhRb1RhxBJjZ7ZZCMzMDOhEbXag1hjDrA=";
+    hash = "sha256-P8Y6JOgxGAVWT9DfbNLHVJnsPBcrUkHEumkU56riI10=";
   };
 
-  buildInputs = [
-    nodejs
-  ];
+  buildInputs = [ nodejs ];
 
-  nativeBuildInputs = [
-    makeBinaryWrapper
-  ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   installPhase = ''
     runHook preInstall
@@ -55,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Programming language for simple and correct applications";
     homepage = "https://gren-lang.org";
     license = lib.licenses.bsd3;
+    platforms = lib.intersectLists haskellPackages.ghc.meta.platforms nodejs.meta.platforms;
     mainProgram = "gren";
     maintainers = with lib.maintainers; [
       robinheghan
