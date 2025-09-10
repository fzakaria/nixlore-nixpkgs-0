From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotdl: 4.2.11 -> 4.4.2
Date: Wed, 10 Sep 2025 01:27:40 +0000
Message-ID: <441637.patch.b3cc172e19b4@nixpkgs.nixlore.dev>
In-Reply-To: <441637@nixpkgs.nixlore.dev>
References: <441637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441637/commits/b3cc172e19b42fa6861aa06d6e8c99ff78ebce45
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spotDL/spotify-downloader/compare/v4.2.11...v4.4.2

Changelog: https://github.com/spotDL/spotify-downloader/releases/tag/v4.4.2
---
 pkgs/by-name/sp/spotdl/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
index c57a2f03fdbf..faff6ff7b5e8 100644
--- a/pkgs/by-name/sp/spotdl/package.nix
+++ b/pkgs/by-name/sp/spotdl/package.nix
@@ -1,28 +1,29 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   ffmpeg,
+  writableTmpDirAsHomeHook,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "spotdl";
-  version = "4.2.11";
+  version = "4.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spotDL";
     repo = "spotify-downloader";
     tag = "v${version}";
-    hash = "sha256-9PlqnpUlV5b8g+lctGjVL1Xgf25SS5xqkDaa1bSlxpk=";
+    hash = "sha256-guQ8fIA20wtCkB5CkU7zg/INE+g8/fvQfIs5TNteQGo=";
   };
 
-  build-system = with python3.pkgs; [ poetry-core ];
+  build-system = with python3Packages; [ hatchling ];
 
   pythonRelaxDeps = true;
 
   dependencies =
-    with python3.pkgs;
+    with python3Packages;
     [
       beautifulsoup4
       fastapi
@@ -45,18 +46,15 @@ python3.pkgs.buildPythonApplication rec {
     ]
     ++ python-slugify.optional-dependencies.unidecode;
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     pyfakefs
     pytest-mock
     pytest-subprocess
     pytest-vcr
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTestPaths = [
     # Tests require networking
     "tests/test_init.py"
@@ -91,7 +89,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Download your Spotify playlists and songs along with album art and metadata";
     homepage = "https://github.com/spotDL/spotify-downloader";
-    changelog = "https://github.com/spotDL/spotify-downloader/releases/tag/v${version}";
+    changelog = "https://github.com/spotDL/spotify-downloader/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
     mainProgram = "spotdl";
