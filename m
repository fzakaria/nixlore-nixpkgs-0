From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbera: 3.2.1 -> 3.3.0
Date: Fri, 06 Nov 2026 21:53:06 +0000
Message-ID: <584172.patch.9a5347c822ae@nixpkgs.nixlore.dev>
In-Reply-To: <584172@nixpkgs.nixlore.dev>
References: <584172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584172/commits/9a5347c822aee0e0d552c3a151bbe76cb76f4a26
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbera/package.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ge/gerbera/package.nix b/pkgs/by-name/ge/gerbera/package.nix
index 2c67c4193515..88bde93327fc 100644
--- a/pkgs/by-name/ge/gerbera/package.nix
+++ b/pkgs/by-name/ge/gerbera/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   nixosTests,
@@ -126,26 +125,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gerbera";
-  version = "3.2.1";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     repo = "gerbera";
     owner = "gerbera";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6GEJjX0wDjwXHGgn5d0UOdAyPXS5jekDuI2SY82vOtM=";
+    sha256 = "sha256-4j3TXPdc1MXzt7wFogAbRISPiE9hgySMpZGKuoNeUv0=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/gerbera/gerbera/pull/3889.patch";
-      hash = "sha256-2pR1l+Ss9CHZmdFDtso1vDv4yz9RhteOPS9wmycmUfs=";
-    })
-    (fetchpatch {
-      url = "https://github.com/gerbera/gerbera/pull/3841.patch";
-      hash = "sha256-R43VBw9imoy8HJpjmtBzPgPQyHH5gLaDUymqhWrSj+w=";
-    })
-  ];
-
   postPatch =
     let
       mysqlPatch = lib.optionalString enableMysql ''
