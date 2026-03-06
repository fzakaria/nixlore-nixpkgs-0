From: "yann bernard" <yannbernard@yannbernard.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: 3.9.2 -> 3.11.0
Date: Fri, 06 Mar 2026 12:52:29 +0000
Message-ID: <497207.patch.a098ee713b00@nixpkgs.nixlore.dev>
In-Reply-To: <497207@nixpkgs.nixlore.dev>
References: <497207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497207/commits/a098ee713b00f1c4549c4c5341ff9e7f494cc2e4
X-GitHub-Login: DayVil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/mealie-frontend.nix |  2 +-
 pkgs/by-name/me/mealie/package.nix         | 13 +++++++------
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index d5c771b2bc5b..cc97b1f93819 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/frontend/yarn.lock";
-    hash = "sha256-sZk7OEkJdBZRU9ysRDCetzv09XrK5GhPaxxEBD8k5rw=";
+    hash = "sha256-aYgTdHrorLNBYVNwVyYSTfAqtvn1JB0FBAkoem0vNSU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index f1506a30cf2d..29eeb6a5753c 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -4,24 +4,24 @@
   fetchFromGitHub,
   makeWrapper,
   nixosTests,
-  python3Packages,
+  python312Packages,
   nltk-data,
   writeShellScript,
   nix-update-script,
 }:
 
 let
-  version = "3.9.2";
+  version = "3.11.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-jR9NGguxobUenjnvh6vhZztntxNM2rkwkWcq/DeB4JY=";
+    hash = "sha256-JZ1NGhL/cDj4EOIPttmh0o1oipaL3mcMUNdj8SlTQAA=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
 
-  pythonpkgs = python3Packages;
+  pythonpkgs = python312Packages;
   python = pythonpkgs.python;
 in
 pythonpkgs.buildPythonApplication rec {
@@ -62,7 +62,7 @@ pythonpkgs.buildPythonApplication rec {
       paho-mqtt
       pillow
       pillow-heif
-      psycopg2 # pgsql optional-dependencies
+      psycopg2
       pydantic
       pydantic-settings
       pyhumps
@@ -81,6 +81,7 @@ pythonpkgs.buildPythonApplication rec {
       typing-extensions
       tzdata
       uvicorn
+      freezegun
     ]
     ++ uvicorn.optional-dependencies.standard;
 
@@ -88,7 +89,7 @@ pythonpkgs.buildPythonApplication rec {
     rm -rf dev # Do not need dev scripts & code
 
     substituteInPlace pyproject.toml \
-     --replace-fail '"setuptools==80.9.0"' '"setuptools"'
+     --replace-fail '"setuptools==82.0.0"' '"setuptools"'
 
     substituteInPlace mealie/__init__.py \
       --replace-fail '__version__ = ' '__version__ = "v${version}" #'
