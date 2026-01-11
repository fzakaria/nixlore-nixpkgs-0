From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: 3.5.0 -> 3.9.2
Date: Sun, 11 Jan 2026 21:52:20 +0000
Message-ID: <479161.patch.3b4036ca342b@nixpkgs.nixlore.dev>
In-Reply-To: <479161@nixpkgs.nixlore.dev>
References: <479161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479161/commits/3b4036ca342b36d2601e7c16a763a30bcb79ce2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mealie-recipes/mealie/releases/tag/refs/tags/v3.9.2
(cherry picked from commit 911ca492e3facff20060055e7eb65ccfb3e5f476)
---
 pkgs/by-name/me/mealie/mealie-frontend.nix | 3 +--
 pkgs/by-name/me/mealie/package.nix         | 7 +++++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index 5db17c2706ba..59df9c0e46f5 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -1,7 +1,6 @@
 src: version:
 {
   lib,
-  fetchFromGitHub,
   fetchYarnDeps,
   dart-sass,
   nodePackages_latest,
@@ -20,7 +19,7 @@ stdenv.mkDerivation {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/frontend/yarn.lock";
-    hash = "sha256-qwxsnl9xKzNJEomMB4p8eaiybmlpeUgSUpJtIRhF1Cw=";
+    hash = "sha256-sZk7OEkJdBZRU9ysRDCetzv09XrK5GhPaxxEBD8k5rw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index eac66b1484c1..f1506a30cf2d 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -11,12 +11,12 @@
 }:
 
 let
-  version = "3.5.0";
+  version = "3.9.2";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-rZOmu2xplIyMgX0uk5XCKf79qWfftHVELYNXdlzYkrY=";
+    hash = "sha256-jR9NGguxobUenjnvh6vhZztntxNM2rkwkWcq/DeB4JY=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
@@ -87,6 +87,9 @@ pythonpkgs.buildPythonApplication rec {
   postPatch = ''
     rm -rf dev # Do not need dev scripts & code
 
+    substituteInPlace pyproject.toml \
+     --replace-fail '"setuptools==80.9.0"' '"setuptools"'
+
     substituteInPlace mealie/__init__.py \
       --replace-fail '__version__ = ' '__version__ = "v${version}" #'
   '';
