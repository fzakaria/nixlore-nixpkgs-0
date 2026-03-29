From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dl-librescore: cleanup
Date: Sun, 29 Mar 2026 04:09:53 +0000
Message-ID: <504590.patch.3f1137f38868@nixpkgs.nixlore.dev>
In-Reply-To: <504590@nixpkgs.nixlore.dev>
References: <504590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504590/commits/3f1137f3886840ad796ab03d6ccb2c1e0e4bd6e3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dl-librescore/package.nix | 36 ++++++++++++++---------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/dl/dl-librescore/package.nix b/pkgs/by-name/dl/dl-librescore/package.nix
index caa496bc61a4..56783826a036 100644
--- a/pkgs/by-name/dl/dl-librescore/package.nix
+++ b/pkgs/by-name/dl/dl-librescore/package.nix
@@ -1,22 +1,23 @@
 {
-  lib,
-  stdenv,
   buildNpmPackage,
+  cctools,
   fetchFromGitHub,
   fetchpatch,
-  python3,
-  cctools,
+  lib,
+  nix-update-script,
   nodejs_22,
+  python3Minimal,
+  stdenvNoCC,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "dl-librescore";
   version = "0.35.34";
 
   src = fetchFromGitHub {
     owner = "LibreScore";
     repo = "dl-librescore";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-IuHX4wFhilSK09WWNopHtkAfd9Mm2oo5M2m4KcRkCBE=";
   };
 
@@ -25,6 +26,13 @@ buildNpmPackage rec {
   npmDepsHash = "sha256-jeo2z0Ha2nn0XHQqXBb2UWpvHXs+64Pz1ny0U8U6Ing=";
   npmDepsFetcherVersion = 2;
 
+  makeCacheWritable = true;
+
+  nativeBuildInputs = [
+    python3Minimal
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ cctools ];
+
   patches = [
     # https://github.com/LibreScore/dl-librescore/pull/144
     (fetchpatch {
@@ -34,14 +42,14 @@ buildNpmPackage rec {
     })
   ];
 
-  makeCacheWritable = true;
+  postPatch = ''
+    for file in src/i18n/*.json; do
+      substituteInPlace "$file" --replace-quiet \
+        'Run npm i -g dl-librescore@{{latest}} to update' ""
+    done
+  '';
 
-  nativeBuildInputs = [
-    python3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-  ];
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Download sheet music";
@@ -50,4 +58,4 @@ buildNpmPackage rec {
     mainProgram = "dl-librescore";
     maintainers = [ ];
   };
-}
+})
