From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mecab: build ipadic from source
Date: Sat, 29 Nov 2025 01:38:02 +0000
Message-ID: <466130.patch.d8bcbb190b50@nixpkgs.nixlore.dev>
In-Reply-To: <466130@nixpkgs.nixlore.dev>
References: <466130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466130/commits/d8bcbb190b500922879f51e38622550ab96c9cc0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mecab/ipadic.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/mecab/ipadic.nix b/pkgs/by-name/me/mecab/ipadic.nix
index f32518fecb03..b3ecb078de31 100644
--- a/pkgs/by-name/me/mecab/ipadic.nix
+++ b/pkgs/by-name/me/mecab/ipadic.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   buildPackages,
   callPackage,
 }:
@@ -13,10 +13,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mecab-ipadic";
   version = "2.7.0-20070801";
 
-  src = fetchurl {
-    url = "https://drive.google.com/uc?export=download&id=0B4y35FiV1wh7MWVlSDBCSXZMTXM";
-    name = "mecab-ipadic-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ti9SfYgcUEV2uu2cbvZWFVRlixdc5q4AlqYDB+SeNSM=";
+  src = fetchFromGitHub {
+    owner = "taku910";
+    repo = "mecab";
+    rev = "2fd29256c6d5e1b10211cac838069ee9ede8c77a";
+    hash = "sha256-FKRm4bIBhmE4gafg9JeMnpjXbAu4c7l7XIJVbnsRVi8=";
+    rootDir = "mecab-ipadic";
   };
 
   buildInputs = [ mecab-nodic ];
