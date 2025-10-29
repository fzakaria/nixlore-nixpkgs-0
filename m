From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjodycode: 4.1 -> 4.1.1
Date: Wed, 29 Oct 2025 21:43:43 +0000
Message-ID: <456826.patch.f28bdf71bfa9@nixpkgs.nixlore.dev>
In-Reply-To: <456826@nixpkgs.nixlore.dev>
References: <456826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456826/commits/f28bdf71bfa9a1e7e66453ca20e9545bd8644e64
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://codeberg.org/jbruchon/libjodycode/src/tag/v4.1.1/CHANGES.txt
---
 pkgs/by-name/li/libjodycode/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libjodycode/package.nix b/pkgs/by-name/li/libjodycode/package.nix
index 072fd1519689..4d936184afb0 100644
--- a/pkgs/by-name/li/libjodycode/package.nix
+++ b/pkgs/by-name/li/libjodycode/package.nix
@@ -2,14 +2,13 @@
   lib,
   stdenv,
   fetchFromGitea,
-  fetchpatch,
   jdupes,
   fixDarwinDylibNames,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjodycode";
-  version = "4.1";
+  version = "4.1.1";
 
   outputs = [
     "out"
@@ -22,22 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jbruchon";
     repo = "libjodycode";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IBOCl5iFxKwanA28JG4wEzy9tNb6TznKK8RJET8CtSY=";
+    hash = "sha256-vuFANaQLJjyRTw+0ggye4TpFiqVa50GaRVKboagsJ7Q=";
   };
 
-  patches = [
-    # Fix linux build failure, drop after 4.1 release.
-    (fetchpatch {
-      name = "linux-build-fix.patch";
-      url = "https://codeberg.org/jbruchon/libjodycode/commit/07294bbfd6c3c4be42c40c9ed81eebb5cd3d83a0.patch";
-      hash = "sha256-qgP8MgGenGebM7n5zpPJ1WTsYUTCZwcWUloUKToc1eo=";
-    })
-  ];
-
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   env.PREFIX = placeholder "out";
 
+  enableParallelBuilding = true;
+
   passthru.tests = {
     inherit jdupes;
   };
