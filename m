From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: 3.0.0 -> 3.0.1
Date: Wed, 26 Nov 2025 10:10:02 +0000
Message-ID: <465211.patch.82162894cbf2@nixpkgs.nixlore.dev>
In-Reply-To: <465211@nixpkgs.nixlore.dev>
References: <465211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465211/commits/82162894cbf2b8842b6386093b5c69834b8502af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e4a63c79bb1254bc424649e6243cf69f8499dfa)
---
 pkgs/by-name/um/umami/package.nix  | 18 +++++-------------
 pkgs/by-name/um/umami/sources.json |  6 +++---
 2 files changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index c8c4a0c1ae0b..2ef0bee981f0 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  fetchpatch,
   fetchurl,
   makeWrapper,
   nixosTests,
@@ -73,7 +72,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "umami";
-  version = "3.0.0";
+  version = "3.0.1";
 
   nativeBuildInputs = [
     makeWrapper
@@ -85,17 +84,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "umami-software";
     repo = "umami";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z8YsHTx5k+imeuVALF6Lx+Ksho35+r7tWo863zqUFzI=";
+    hash = "sha256-M2SWsmvXzOe6ob46ntQ8X8/uOx6/Q5On6zSnkv83uj8=";
   };
 
-  patches = [
-    # Fix tests on v3.0.0. Remove on the next version.
-    (fetchpatch {
-      url = "https://github.com/umami-software/umami/commit/6135ef9dd218186ed663f89a511fa66bfecc6aec.patch";
-      hash = "sha256-uakKh8M8oC0fqQyPhosefg05+atRU3SVi7Y/xgIWq8M=";
-    })
-  ];
-
   # install dev dependencies as well, for rollup
   pnpmInstallFlags = [ "--prod=false" ];
 
@@ -107,7 +98,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       src
       ;
     fetcherVersion = 2;
-    hash = "sha256-0E2grcK8n4Xi30eCAVQtmWSQna0B1A/lctP+rEzxQ3A=";
+    hash = "sha256-Gpl57tTV4ML4ukRMzRu8taO75kyzYwa5PyM0jGbrhHI=";
   };
 
   env.CYPRESS_INSTALL_BINARY = "0";
@@ -137,7 +128,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   checkPhase = ''
     runHook preCheck
 
-    pnpm test
+    # Skip broken test: https://github.com/umami-software/umami/issues/3773
+    pnpm test --testPathIgnorePatterns="src/lib/__tests__/detect.test.ts"
 
     runHook postCheck
   '';
diff --git a/pkgs/by-name/um/umami/sources.json b/pkgs/by-name/um/umami/sources.json
index 6ff509f959ed..07892901f585 100644
--- a/pkgs/by-name/um/umami/sources.json
+++ b/pkgs/by-name/um/umami/sources.json
@@ -1,7 +1,7 @@
 {
   "geocities": {
-    "rev": "57b66ab58d27b6f5445d88335d39a1e042c82b42",
-    "date": "2025-11-08",
-    "hash": "sha256-quiGzD+rjpcIv4InJ5lbYnLn2AOmdlIW0cYCgPkShMM="
+    "rev": "b8e72beea52d6f23f12b1a554342f29b101a252e",
+    "date": "2025-11-17",
+    "hash": "sha256-mdhOsfuYIKoellpv/M4LM5drTdimvMfFOCYYacbTuJU="
   }
 }
