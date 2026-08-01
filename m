From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microscheme: 0.9.3 -> 0.9.4
Date: Sat, 01 Aug 2026 13:17:23 +0000
Message-ID: <548087.patch.a93ccd86427c@nixpkgs.nixlore.dev>
In-Reply-To: <548087@nixpkgs.nixlore.dev>
References: <548087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548087/commits/a93ccd86427c1cc28d7c668ed246032903bf1f6e
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched `rev` with `tag` and `sha256` with `hash`
Switched deprecated `--replace` with `--replace-fail`
Added `buildFlags` to `make build` instead of default `make all`
---
 pkgs/by-name/mi/microscheme/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/microscheme/package.nix b/pkgs/by-name/mi/microscheme/package.nix
index b64055660f8a..cb0ad589cefa 100644
--- a/pkgs/by-name/mi/microscheme/package.nix
+++ b/pkgs/by-name/mi/microscheme/package.nix
@@ -8,17 +8,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microscheme";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "ryansuchocki";
     repo = "microscheme";
-    rev = "v${finalAttrs.version}";
-    sha256 = "5qTWsBCfj5DCZ3f9W1bdo6WAc1DZqVxg8D7pwC95duQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/LUiPZRV1AuCvKS1+0S0JCHauZMPGr2eXag0dnPk1K0=";
   };
 
   postPatch = ''
-    substituteInPlace makefile --replace gcc ${stdenv.cc.targetPrefix}cc
+    substituteInPlace makefile \
+      --replace-fail gcc ${stdenv.cc.targetPrefix}cc \
+      --replace-fail " -Werror" ""
   '';
 
   nativeBuildInputs = [
@@ -27,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  buildFlags = [ "build" ];
 
   meta = {
     homepage = "https://ryansuchocki.github.io/microscheme/";
