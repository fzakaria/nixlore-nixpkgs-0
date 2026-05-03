From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gappa: 1.6.1 -> 1.8.0
Date: Sun, 03 May 2026 17:57:52 +0000
Message-ID: <516175.patch.5259888e4cff@nixpkgs.nixlore.dev>
In-Reply-To: <516175@nixpkgs.nixlore.dev>
References: <516175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516175/commits/5259888e4cff6ae5cc5664dedad4fbb14deb01eb
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gappa/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gappa/package.nix b/pkgs/by-name/ga/gappa/package.nix
index 6df1dded2850..2c8f189024d0 100644
--- a/pkgs/by-name/ga/gappa/package.nix
+++ b/pkgs/by-name/ga/gappa/package.nix
@@ -5,27 +5,40 @@
   gmp,
   mpfr,
   boost,
+  flex,
+  bison,
   versionCheckHook,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gappa";
-  version = "1.6.1";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "https://gappa.gitlabpages.inria.fr/releases/gappa-${finalAttrs.version}.tar.gz";
-    hash = "sha256-1ux5ImKR8edXyvL21w3jY2o4/fATEjO2SMzS8B0o8Ok=";
+    hash = "sha256-dA1gOwRkW7lEo04bMldFHX0Chs8gMbd0Yl4/HhYK4qo";
   };
 
   strictDeps = true;
 
+  nativeBuildInputs = [
+    flex
+    bison
+  ];
+
   buildInputs = [
     gmp
     mpfr
     boost.dev
   ];
 
+  # For darwin sandboxed builds
+  postPatch = ''
+    substituteInPlace remake.cpp \
+      --replace 'tempnam(NULL, "rmk-")' 'tempnam(".", "rmk-")'
+  '';
+
   buildPhase = ''
     runHook preBuild
 
