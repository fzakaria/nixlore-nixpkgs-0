From: "Christoph Hrdinka" <c.git@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hugin: 2024.0.1 -> 2025.0.0
Date: Mon, 08 Dec 2025 19:44:53 +0000
Message-ID: <469077.patch.bec1f54cbf3b@nixpkgs.nixlore.dev>
In-Reply-To: <469077@nixpkgs.nixlore.dev>
References: <469077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469077/commits/bec1f54cbf3bc9b3c1f0af5490feac625ea9f1e3
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/hugin/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/hugin/default.nix b/pkgs/applications/graphics/hugin/default.nix
index aad78856a954..1e9f0c735191 100644
--- a/pkgs/applications/graphics/hugin/default.nix
+++ b/pkgs/applications/graphics/hugin/default.nix
@@ -36,11 +36,11 @@
 
 stdenv.mkDerivation rec {
   pname = "hugin";
-  version = "2024.0.1";
+  version = "2025.0.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/hugin/hugin-${version}.tar.bz2";
-    hash = "sha256-E+wM3utOtjFJyDN2jT43Tnz1pqjY0C1QiFzklvBbp+Q=";
+    hash = "sha256-DeJ6XVQy421OXTisJde8r8e33VQqqwMWQKYe1mdnB2w";
   };
 
   buildInputs = [
@@ -82,6 +82,13 @@ stdenv.mkDerivation rec {
   # disable installation of the python scripting interface
   cmakeFlags = [ "-DBUILD_HSI:BOOl=OFF" ];
 
+  # hugin libs are added to NEEDED but not to RUNPATH
+  postFixup = ''
+    for p in $out/bin/..*; do
+      patchelf "$p" --add-rpath $out/lib/hugin
+    done
+  '';
+
   postInstall = ''
     for p in $out/bin/*; do
       wrapProgram "$p" \
