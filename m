From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] paperless-ngx: 3.1.3 -> 3.2.1
Date: Wed, 23 Sep 2026 22:15:21 +0000
Message-ID: <566339.patch.d35cf6bf041c@nixpkgs.nixlore.dev>
In-Reply-To: <566339@nixpkgs.nixlore.dev>
References: <566339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566339/commits/d35cf6bf041c83016d76235b4127059478a1cc1a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.2.0
Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.2.1
Diff: https://github.com/paperless-ngx/paperless-ngx/compare/v3.1.3...v3.2.1
---
 nixos/modules/services/misc/paperless.nix  |  4 ----
 pkgs/by-name/pa/paperless-ngx/frontend.nix |  2 +-
 pkgs/by-name/pa/paperless-ngx/package.nix  | 24 +++++++---------------
 3 files changed, 8 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index db2406603c39..c6c6522114a8 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -38,12 +38,8 @@ let
     PAPERLESS_REDIS = "unix://${redisServer.unixSocket}";
   }
   // lib.optionalAttrs (cfg.settings.PAPERLESS_AI_ENABLED or true) {
-    NLTK_DATA = cfg.package.nltkDataDir;
     TIKTOKEN_CACHE_DIR = cfg.package.tiktokenCacheDir;
   }
-  // lib.optionalAttrs (cfg.settings.PAPERLESS_ENABLE_NLTK or true) {
-    PAPERLESS_NLTK_DIR = cfg.package.nltkDataDir;
-  }
   // lib.optionalAttrs (cfg.openMPThreadingWorkaround) {
     OMP_NUM_THREADS = "1";
   }
diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index 0afd491d0625..433e05cee3fb 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     inherit (finalAttrs) pname version src;
     fetcherVersion = 4;
-    hash = "sha256-YYj6ZywzdQRyrCfTThbJz6gFiaiuYvXUzEpxvXT6zho=";
+    hash = "sha256-xVo3+C3VtPcuLynyuUC1KYVrBiWWyT1f7SDPZI8Pzic=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index c7c61af3083a..7af9f6fe9ca7 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -17,8 +17,6 @@
   tesseract5,
   poppler-utils,
   liberation_ttf,
-  symlinkJoin,
-  nltk-data,
   lndir,
   nix-update-script,
   extraPythonPackageOverrides ? (_final: _prev: { }),
@@ -47,15 +45,6 @@ let
     poppler-utils
   ];
 
-  nltkDataDir = symlinkJoin {
-    name = "paperless-ngx-nltk-data";
-    paths = with nltk-data; [
-      punkt-tab
-      snowball-data
-      stopwords
-    ];
-  };
-
   # The paperless_ai want tiktoken's cl100k_base tokenizer. If not provided, they would try to download them and fail.
   # Seed tiktoken's on-disk cache instead so the tests can run and succeed offline; it keys cached files by sha1 of the download URL.
   tiktokenCacheDir = linkFarm "paperless-ngx-tiktoken-cache" [
@@ -70,14 +59,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.1.3";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iTNl+TGs9NbbPl1Z+Y7z5DaBIv//Fcq21A9zhkmqIuw=";
+    hash = "sha256-z9M3BS4YbWyr3Y2RepSYyzZHumL4ohqivt5NXSncucg=";
   };
 
   postPatch = ''
@@ -151,7 +140,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       llama-index-llms-ollama
       llama-index-llms-openai-like
       mysqlclient
-      nltk
       ocrmypdf
       openai
       pathvalidate
@@ -175,11 +163,15 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       torch
       watchfiles
       whitenoise
+      whoosh-compat
       zxing-cpp
     ]
     ++ django-allauth.optional-dependencies.mfa
     ++ django-allauth.optional-dependencies.socialaccount
-    ++ redis.optional-dependencies.hiredis;
+    ++ gotenberg-client.optional-dependencies.httpx
+    ++ redis.optional-dependencies.hiredis
+    ++ tika-client.optional-dependencies.httpx
+    ++ whoosh-compat.optional-dependencies.tantivy;
 
   postBuild = ''
     # v3 rejects the default secret key at import, which the manage.py calls below hit.
@@ -253,7 +245,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     export PATH="${path}:$PATH"
     export HOME=$(mktemp -d)
     export XDG_DATA_DIRS="${liberation_ttf}/share:$XDG_DATA_DIRS"
-    export PAPERLESS_NLTK_DIR=${finalAttrs.passthru.nltkDataDir}
     # Limit threads per worker based on NIX_BUILD_CORES, capped at 256
     # ocrmypdf has an internal limit of 256 jobs and will fail with more:
     # https://github.com/ocrmypdf/OCRmyPDF/blob/66308c281306302fac3470f587814c3b212d0c40/src/ocrmypdf/cli.py#L234
@@ -293,7 +284,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       meta = removeAttrs finalAttrs.meta [ "mainProgram" ];
     };
     inherit
-      nltkDataDir
       path
       tesseract5
       tiktokenCacheDir
