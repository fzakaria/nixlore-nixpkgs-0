From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.snuggs: remove click & uneeded patch
Date: Sun, 05 Jul 2026 22:04:51 +0000
Message-ID: <538797.patch.862c515c13e6@nixpkgs.nixlore.dev>
In-Reply-To: <538797@nixpkgs.nixlore.dev>
References: <538797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538797/commits/862c515c13e6ef249c9368c48bebf56ee5f3f2c1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snuggs/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/snuggs/default.nix b/pkgs/development/python-modules/snuggs/default.nix
index dd7b45d8864b..8ef0ffa6614a 100644
--- a/pkgs/development/python-modules/snuggs/default.nix
+++ b/pkgs/development/python-modules/snuggs/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  click,
   numpy,
   setuptools,
   pyparsing,
@@ -26,17 +24,7 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  patches = [
-    # Use non-strict xfail for failing tests
-    # https://github.com/mapbox/snuggs/pull/28
-    (fetchpatch {
-      url = "https://github.com/sebastic/snuggs/commit/3b8e04a35ed33a7dd89f0194542b22c7bde867f4.patch";
-      hash = "sha256-SfW4l4BH94rPdskRVHEsZM0twmlV9IPftRU/BBZsjBU=";
-    })
-  ];
-
   dependencies = [
-    click
     numpy
     pyparsing
   ];
