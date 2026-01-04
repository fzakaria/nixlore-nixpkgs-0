From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: 3.5.0 -> 3.9.2
Date: Sun, 04 Jan 2026 11:12:06 +0000
Message-ID: <476826.patch.911ca492e3fa@nixpkgs.nixlore.dev>
In-Reply-To: <476826@nixpkgs.nixlore.dev>
References: <476826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476826/commits/911ca492e3facff20060055e7eb65ccfb3e5f476
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mealie-recipes/mealie/releases/tag/refs/tags/v3.9.2
---
 pkgs/by-name/me/mealie/mealie-frontend.nix | 3 +--
 pkgs/by-name/me/mealie/package.nix         | 7 +++++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index 4b67cb496852..d5c771b2bc5b 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -1,7 +1,6 @@
 src: version:
 {
   lib,
-  fetchFromGitHub,
   fetchYarnDeps,
   dart-sass,
   nodejs,
@@ -17,7 +16,7 @@ stdenv.mkDerivation {
 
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
