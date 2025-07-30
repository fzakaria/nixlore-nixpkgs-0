From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linbox: 1.7.0 -> 1.7.1
Date: Wed, 30 Jul 2025 13:27:07 +0000
Message-ID: <429606.patch.c31993cebe15@nixpkgs.nixlore.dev>
In-Reply-To: <429606@nixpkgs.nixlore.dev>
References: <429606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429606/commits/c31993cebe151fa69b62b590f4aa09cec3a4867c
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linbox/package.nix | 31 ++----------------------------
 1 file changed, 2 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/li/linbox/package.nix b/pkgs/by-name/li/linbox/package.nix
index fe715967282b..9ddefae70028 100644
--- a/pkgs/by-name/li/linbox/package.nix
+++ b/pkgs/by-name/li/linbox/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   givaro,
   pkg-config,
@@ -16,41 +15,15 @@ assert (!blas.isILP64) && (!lapack.isILP64);
 
 stdenv.mkDerivation rec {
   pname = "linbox";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "linbox-team";
     repo = "linbox";
     rev = "v${version}";
-    sha256 = "sha256-mW84a98KPLqcHMjX3LIYTmVe0ngUdz6RJLpoDaAqKU8=";
+    sha256 = "sha256-WUSQI9svxbrDTtWBjCF2XMhRFdKwCht8XBmJIJ3DR1E=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/linbox-team/linbox/commit/4be26e9ef0eaf36a9909e5008940e8bf7dc625b6.patch";
-      sha256 = "PX0Tik7blXOV2vHUq92xMxaADkNoNGiax4qrjQyGK6U=";
-    })
-    (fetchpatch {
-      name = "gcc-14.patch";
-      url = "https://github.com/linbox-team/linbox/commit/b8f2d4ccdc0af4418d14f72caf6c4d01969092a3.patch";
-      includes = [
-        "linbox/matrix/sparsematrix/sparse-ell-matrix.h"
-        "linbox/matrix/sparsematrix/sparse-ellr-matrix.h"
-      ];
-      hash = "sha256-sqwgHkECexR2uX/SwYP7r9ZGHnGG+i4RXtfnvWsVQlk=";
-    })
-    (fetchpatch {
-      name = "clang-19.patch";
-      url = "https://github.com/linbox-team/linbox/commit/4f7a9bc830696b2f2c0219feaa74e85202700412.patch";
-      hash = "sha256-DoKh8/+2WPbMhN9MhpKmQ5sKmizD9iE81zS/XI0aM9Q=";
-    })
-    (fetchpatch {
-      name = "clang-19.patch";
-      url = "https://github.com/linbox-team/linbox/commit/4a1e1395804d4630ec556c61ba3f2cb67e140248.patch";
-      hash = "sha256-sCe/8hb27RuMxU1XXWsVU5gaGk2V+T6Ee7yrC5G5Hsc=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
