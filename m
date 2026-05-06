From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intercal: 0.31 -> 0.34
Date: Wed, 06 May 2026 07:39:22 +0000
Message-ID: <517169.patch.c7749f59e414@nixpkgs.nixlore.dev>
In-Reply-To: <517169@nixpkgs.nixlore.dev>
References: <517169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517169/commits/c7749f59e414f9489ee7aaebb8d0fb00a28c1f4d
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intercal/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/in/intercal/package.nix b/pkgs/by-name/in/intercal/package.nix
index 70dc84c82994..341320a72ae7 100644
--- a/pkgs/by-name/in/intercal/package.nix
+++ b/pkgs/by-name/in/intercal/package.nix
@@ -3,37 +3,37 @@
   stdenv,
   fetchurl,
   fetchpatch,
-  pkg-config,
+  autoreconfHook,
   bison,
   flex,
   makeWrapper,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
 
   pname = "intercal";
-  version = "0.31";
+  version = "0.34";
 
   src = fetchurl {
     url = "http://catb.org/esr/intercal/intercal-${version}.tar.gz";
-    sha256 = "1z2gpa5rbqb7jscqlf258k0b0jc7d2zkyipb5csjpj6d3sw45n4k";
+    hash = "sha256-fvYUjDUd9mhGbi3L15UXci+RwzyqORWVcTfzgzcfjVU=";
   };
 
   patches = [
-    # Pull patch pending upstream inclusion for -fno-common toolchains:
-    #   https://gitlab.com/esr/intercal/-/issues/4
+    # fix user program compilation with gcc15, remove after next release
     (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-lang/c-intercal/files/c-intercal-31.0-no-common.patch?id=a110a98b4de6f280d770ba3cc92a4612326205a3";
-      sha256 = "03523fc40042r2ryq5val27prlim8pld4950qqpawpism4w3y1p2";
+      url = "https://gitlab.com/esr/intercal/-/commit/ad504ff6f800a40902d5472b2ca7fc310eae0270.patch";
+      hash = "sha256-hEMsudpqzZXB1pdV7y+Tc1YFIaJwen8288jGBFku82M=";
     })
   ];
 
   nativeBuildInputs = [
-    pkg-config
+    autoreconfHook
     bison
     flex
     makeWrapper
+    pkg-config
   ];
 
   # Intercal invokes gcc, so we need an explicit PATH
