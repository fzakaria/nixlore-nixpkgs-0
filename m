From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] photoprism: enable structuredAttrs
Date: Fri, 30 Oct 2026 23:31:25 +0000
Message-ID: <581188.patch.4e0531c12dad@nixpkgs.nixlore.dev>
In-Reply-To: <581188@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188/commits/4e0531c12dad4cccb5775c9456a61e70ae2db877
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: rntpts <git@rntpts.de>
---
 pkgs/by-name/ph/photoprism/backend.nix     | 9 ++++++---
 pkgs/by-name/ph/photoprism/frontend.nix    | 2 ++
 pkgs/by-name/ph/photoprism/onnxruntime.nix | 2 ++
 pkgs/by-name/ph/photoprism/package.nix     | 2 ++
 4 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 8a6ab27d994e..f43be86a9de4 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -29,6 +29,8 @@ buildGo127Module {
   inherit src version;
   pname = "photoprism-backend";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -53,9 +55,10 @@ buildGo127Module {
 
   subPackages = [ "cmd/photoprism" ];
 
-  CGO_CFLAGS = "-I${libtensorflow}/include";
-
-  CGO_LDFLAGS = "-L${libtensorflow} -ltensorflow_framework";
+  env = {
+    CGO_CFLAGS = "-I${libtensorflow}/include";
+    CGO_LDFLAGS = "-L${libtensorflow} -ltensorflow_framework";
+  };
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index d1d2e1ab4df0..f9460ca66d5f 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -10,6 +10,8 @@ buildNpmPackage {
   inherit src version;
   pname = "photoprism-frontend";
 
+  __structuredAttrs = true;
+
   npmDepsHash = "sha256-/n0AE1yj+T01lu7SDKJcVlExjlF28jHOlH1P0q8xoQA=";
 
   npmWorkspace = "frontend";
diff --git a/pkgs/by-name/ph/photoprism/onnxruntime.nix b/pkgs/by-name/ph/photoprism/onnxruntime.nix
index 3c4b9edd0f3a..ee95871891d8 100644
--- a/pkgs/by-name/ph/photoprism/onnxruntime.nix
+++ b/pkgs/by-name/ph/photoprism/onnxruntime.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "photoprism-onnxruntime";
   version = "1.31.0";
 
+  __structuredAttrs = true;
+
   # photoprism uses yalue/onnxruntime_go which expressly requires finding a version
   # of onnxruntime whose API version matches exactly what was found at build time.
   # for ease of packaging and maximum compatibility, we'll use on photoprism's own
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index fdd3c55036a6..ddae37efb618 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -99,6 +99,8 @@ in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname version src;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
   ];
