From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: 3.9.2 -> 3.12.0
Date: Mon, 02 Mar 2026 16:29:16 +0000
Message-ID: <495881.patch.17ad49d0da34@nixpkgs.nixlore.dev>
In-Reply-To: <495881@nixpkgs.nixlore.dev>
References: <495881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495881/commits/17ad49d0da34799abf37bc53d86a1e72ee32d05b
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/mealie-frontend.nix |  9 ++++++---
 pkgs/by-name/me/mealie/package.nix         | 21 ++++++++++++++++-----
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index d5c771b2bc5b..016541daa23f 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/frontend/yarn.lock";
-    hash = "sha256-sZk7OEkJdBZRU9ysRDCetzv09XrK5GhPaxxEBD8k5rw=";
+    hash = "sha256-aYgTdHrorLNBYVNwVyYSTfAqtvn1JB0FBAkoem0vNSU=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
 
     yarn config --offline set yarn-offline-mirror "$yarnOfflineCache"
     fixup-yarn-lock yarn.lock
-    yarn install --frozen-lockfile --offline --no-progress --non-interactive --ignore-scripts
+    yarn install --offline --frozen-lockfile --no-progress --non-interactive --ignore-scripts
     patchShebangs node_modules
 
     substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
@@ -60,6 +60,9 @@ stdenv.mkDerivation {
   meta = {
     description = "Frontend for Mealie";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ litchipi ];
+    maintainers = with lib.maintainers; [
+      litchipi
+      esch
+    ];
   };
 }
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index f1506a30cf2d..e06c9f633010 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkgs,
   callPackage,
   fetchFromGitHub,
   makeWrapper,
@@ -11,18 +12,26 @@
 }:
 
 let
-  version = "3.9.2";
+  version = "3.12.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-jR9NGguxobUenjnvh6vhZztntxNM2rkwkWcq/DeB4JY=";
+    hash = "sha256-HjXEoLrjmf4ZfBm6/7f5SJzH7nHSKiMOOMRVrYW0vKY=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
 
   pythonpkgs = python3Packages;
   python = pythonpkgs.python;
+  pyhumps38 = python3Packages.pyhumps.overrideAttrs (oldAttrs: {
+    src = pkgs.fetchFromGitHub {
+      owner = "nficano";
+      repo = "humps";
+      tag = "v3.8.0";
+      hash = "sha256-ElL/LY2V2Z3efdV5FnDy9dSoBltULrzxsjaOx+7W9Oo=";
+    };
+  });
 in
 pythonpkgs.buildPythonApplication rec {
   pname = "mealie";
@@ -50,6 +59,7 @@ pythonpkgs.buildPythonApplication rec {
       beautifulsoup4
       extruct
       fastapi
+      freezegun
       html2text
       httpx
       ingredient-parser-nlp
@@ -65,7 +75,7 @@ pythonpkgs.buildPythonApplication rec {
       psycopg2 # pgsql optional-dependencies
       pydantic
       pydantic-settings
-      pyhumps
+      pyhumps38
       pyjwt
       python-dateutil
       python-dotenv
@@ -88,7 +98,7 @@ pythonpkgs.buildPythonApplication rec {
     rm -rf dev # Do not need dev scripts & code
 
     substituteInPlace pyproject.toml \
-     --replace-fail '"setuptools==80.9.0"' '"setuptools"'
+     --replace-fail '"setuptools==82.0.0"' '"setuptools"'
 
     substituteInPlace mealie/__init__.py \
       --replace-fail '__version__ = ' '__version__ = "v${version}" #'
@@ -147,11 +157,12 @@ pythonpkgs.buildPythonApplication rec {
       the UI editor.
     '';
     homepage = "https://mealie.io";
-    changelog = "https://github.com/mealie-recipes/mealie/releases/tag/${src.rev}";
+    changelog = "https://github.com/mealie-recipes/mealie/releases/tag/${src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       litchipi
       anoa
+      esch
     ];
     mainProgram = "mealie";
   };
