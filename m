From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mecab: build base from source
Date: Sat, 29 Nov 2025 01:38:01 +0000
Message-ID: <466130.patch.7439a8579575@nixpkgs.nixlore.dev>
In-Reply-To: <466130@nixpkgs.nixlore.dev>
References: <466130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466130/commits/7439a857957508c9439037e6d7aa87ef0204abb5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mecab/base.nix    | 12 +++++++-----
 pkgs/by-name/me/mecab/nodic.nix   |  4 ++--
 pkgs/by-name/me/mecab/package.nix |  4 ++--
 3 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/me/mecab/base.nix b/pkgs/by-name/me/mecab/base.nix
index ea572104238c..e4270d04ceb6 100644
--- a/pkgs/by-name/me/mecab/base.nix
+++ b/pkgs/by-name/me/mecab/base.nix
@@ -1,12 +1,14 @@
-{ fetchurl, libiconv }:
+{ fetchFromGitHub, libiconv }:
 
 finalAttrs: {
   version = "0.996";
 
-  src = fetchurl {
-    url = "https://drive.google.com/uc?export=download&id=0B4y35FiV1wh7cENtOXlicTFaRUE";
-    name = "mecab-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4HMyV4MTW3LmZhRceBu0j62lg9UiT7JJD7bBQDumnFk=";
+  src = fetchFromGitHub {
+    owner = "taku910";
+    repo = "mecab";
+    rev = "5a7db65493a0b57d5fc31734e65300320aaf94c8";
+    hash = "sha256-elB0Zr8DDkw3IZvvqVG+OBspZxFLPnvUSM9SRSILYWs=";
+    rootDir = "mecab";
   };
 
   buildInputs = [ libiconv ];
diff --git a/pkgs/by-name/me/mecab/nodic.nix b/pkgs/by-name/me/mecab/nodic.nix
index 7dff23c6869a..905536d8270a 100644
--- a/pkgs/by-name/me/mecab/nodic.nix
+++ b/pkgs/by-name/me/mecab/nodic.nix
@@ -1,11 +1,11 @@
 {
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   libiconv,
 }:
 
 let
-  mecab-base = import ./base.nix { inherit fetchurl libiconv; };
+  mecab-base = import ./base.nix { inherit fetchFromGitHub libiconv; };
 in
 stdenv.mkDerivation (
   finalAttrs:
diff --git a/pkgs/by-name/me/mecab/package.nix b/pkgs/by-name/me/mecab/package.nix
index 1affb5bcd67a..271e73be5426 100644
--- a/pkgs/by-name/me/mecab/package.nix
+++ b/pkgs/by-name/me/mecab/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
   stdenv,
-  fetchurl,
   libiconv,
   callPackage,
+  fetchFromGitHub,
 }:
 
 let
-  mecab-base = import ./base.nix { inherit fetchurl libiconv; };
+  mecab-base = import ./base.nix { inherit fetchFromGitHub libiconv; };
   mecab-ipadic = callPackage ./ipadic.nix { };
 in
 stdenv.mkDerivation (
