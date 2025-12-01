From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manim: 0.19.0 -> 0.19.1
Date: Mon, 01 Dec 2025 09:18:38 +0000
Message-ID: <466768.patch.b30c2f3c6c24@nixpkgs.nixlore.dev>
In-Reply-To: <466768@nixpkgs.nixlore.dev>
References: <466768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466768/commits/b30c2f3c6c24f7bd0310164ace6dc91bca959ccc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ManimCommunity/manim/compare/v0.19.0...v0.19.1

Changelog: https://github.com/ManimCommunity/manim/releases/tag/v0.19.1
---
 .../python-modules/manim/default.nix            | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index 04d864118ac3..e3fe76eddce3 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -5,8 +5,7 @@
   texliveInfraOnly,
 
   # build-system
-  poetry-core,
-  setuptools,
+  hatchling,
 
   # buildInputs
   cairo,
@@ -37,6 +36,8 @@
   tqdm,
   typing-extensions,
   watchdog,
+  pythonAtLeast,
+  audioop-lts,
 
   # optional-dependencies
   jupyterlab,
@@ -187,18 +188,17 @@ in
 buildPythonPackage rec {
   pname = "manim";
   pyproject = true;
-  version = "0.19.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "ManimCommunity";
     repo = "manim";
     tag = "v${version}";
-    hash = "sha256-eQgp/GwKsfQA1ZgqfB3HF2ThEgH3Fbn9uAtcko9pkjs=";
+    hash = "sha256-VkMmIQNLUg6Epttze23vaAA8QOdlnAPQZ7UKpkFRzIk=";
   };
 
   build-system = [
-    poetry-core
-    setuptools
+    hatchling
   ];
 
   patches = [ ./pytest-report-header.patch ];
@@ -231,6 +231,9 @@ buildPythonPackage rec {
     tqdm
     typing-extensions
     watchdog
+  ]
+  ++ lib.optionals (pythonAtLeast "3.13") [
+    audioop-lts
   ];
 
   optional-dependencies = {
@@ -278,7 +281,7 @@ buildPythonPackage rec {
       manim.
     '';
     mainProgram = "manim";
-    changelog = "https://docs.manim.community/en/latest/changelog/${version}-changelog.html";
+    changelog = "https://github.com/ManimCommunity/manim/releases/tag/${src.tag}";
     homepage = "https://github.com/ManimCommunity/manim";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ osbm ];
