From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caffe: modernize derivation
Date: Sat, 18 Apr 2026 16:07:25 +0000
Message-ID: <511179.patch.d6c28e8e1fca@nixpkgs.nixlore.dev>
In-Reply-To: <511179@nixpkgs.nixlore.dev>
References: <511179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511179/commits/d6c28e8e1fcadfc5ef161c791ef6e034fd3d8500
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caffe/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/caffe/package.nix b/pkgs/by-name/ca/caffe/package.nix
index 5bf81aaf04fa..2ed1e7d4f47b 100644
--- a/pkgs/by-name/ca/caffe/package.nix
+++ b/pkgs/by-name/ca/caffe/package.nix
@@ -34,15 +34,15 @@ let
   };
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "caffe";
   version = "1.0";
 
   src = fetchFromGitHub {
     owner = "BVLC";
     repo = "caffe";
-    rev = version;
-    sha256 = "104jp3cm823i3cdph7hgsnj6l77ygbwsy35mdmzhmsi4jxprd9j3";
+    tag = finalAttrs.version;
+    hash = "sha256-Q6aWb5ck6gp/bbUMr/l6/hxqpNUPHngbG3EIVNm4koA=";
   };
 
   nativeBuildInputs = [
@@ -184,4 +184,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
