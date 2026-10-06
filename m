From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: 3.2.1 -> 3.3.0
Date: Tue, 06 Oct 2026 07:50:16 +0000
Message-ID: <570797.patch.6bcdbf25ca1f@nixpkgs.nixlore.dev>
In-Reply-To: <570797@nixpkgs.nixlore.dev>
References: <570797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570797/commits/6bcdbf25ca1f85b7b6d4cfca8519b58110eac1e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paperless-ngx/paperless-ngx/compare/v3.2.1...v3.3.0

Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.3.0
---
 pkgs/by-name/pa/paperless-ngx/frontend.nix |  6 +++++-
 pkgs/by-name/pa/paperless-ngx/package.nix  | 14 ++++++--------
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index 433e05cee3fb..765e7e6436b0 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -13,6 +13,7 @@
   src,
   version,
   meta,
+  buildPackages,
 }:
 let
   pnpm = pnpm_10;
@@ -27,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     inherit (finalAttrs) pname version src;
     fetcherVersion = 4;
-    hash = "sha256-xVo3+C3VtPcuLynyuUC1KYVrBiWWyT1f7SDPZI8Pzic=";
+    hash = "sha256-rUmXx0AbhSXZGIH5uMoidShhT1OjV6pThDvP6spmHYQ=";
   };
 
   nativeBuildInputs = [
@@ -54,6 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    substituteInPlace node_modules/.pnpm/sass-embedded@*/node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe buildPackages.dart-sass}"];'
+
     # cat forcefully disables angular cli's spinner which doesn't work with nix' tty which is 0x0
     pnpm run build --configuration production | cat
 
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 7ee1e1bbe025..e71a5c48f2a2 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -59,14 +59,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.2.1";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z9M3BS4YbWyr3Y2RepSYyzZHumL4ohqivt5NXSncucg=";
+    hash = "sha256-a46gdO5gjPF2Zo+oinfAbKibBgy4UrXTV55HtslyoTk=";
   };
 
   postPatch = ''
@@ -84,12 +84,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "django-allauth"
-    "django-filter"
-    "django-guardian"
-    "drf-spectacular-sidecar"
     "redis"
     "regex"
-    "torch"
+    "turbohtml"
     # requested by maintainer
     "imap-tools"
     "ocrmypdf"
@@ -101,7 +98,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     [
       azure-ai-documentintelligence
       babel
-      bleach
       celery
       channels
       channels-redis
@@ -121,7 +117,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       django-soft-delete
       django-treenode
       djangorestframework
-      djangorestframework-guardian
       drf-spectacular
       drf-spectacular-sidecar
       drf-writable-nested
@@ -162,14 +157,17 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       tantivy
       tika-client
       torch
+      turbohtml
       watchfiles
       whitenoise
       whoosh-compat
       zxing-cpp
     ]
+    ++ celery.optional-dependencies.redis
     ++ django-allauth.optional-dependencies.mfa
     ++ django-allauth.optional-dependencies.socialaccount
     ++ gotenberg-client.optional-dependencies.httpx
+    ++ ocrmypdf.optional-dependencies.heic or [ ]
     ++ redis.optional-dependencies.hiredis
     ++ tika-client.optional-dependencies.httpx
     ++ whoosh-compat.optional-dependencies.tantivy;
