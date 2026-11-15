From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octosuite: 3.1.1 -> 5.2.0
Date: Sun, 15 Nov 2026 02:01:06 +0000
Message-ID: <588432.patch.cc1c7df5d789@nixpkgs.nixlore.dev>
In-Reply-To: <588432@nixpkgs.nixlore.dev>
References: <588432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588432/commits/cc1c7df5d789487772127d793d2077e61c0ac011
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bellingcat/octosuite/releases/tag/5.2.0
---
 pkgs/by-name/oc/octosuite/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/oc/octosuite/package.nix b/pkgs/by-name/oc/octosuite/package.nix
index 7b6ac8856f81..5d60ac242cf9 100644
--- a/pkgs/by-name/oc/octosuite/package.nix
+++ b/pkgs/by-name/oc/octosuite/package.nix
@@ -6,21 +6,17 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "octosuite";
-  version = "3.1.1";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bellingcat";
     repo = "octosuite";
     tag = finalAttrs.version;
-    hash = "sha256-bgTAGIJbxOa8q8lMsWa8dHwNZ/jXiWGQOp921sd2Vdo=";
+    hash = "sha256-Fliy9DR7K9gpGmGtl5r9AL+SmX8UpXisUc19T03dPHA=";
   };
 
-  postPatch = ''
-    # pyreadline3 is Windows-only
-    substituteInPlace pyproject.toml \
-      --replace-fail '"pyreadline3",' ""
-  '';
+  pythonRelaxDeps = [ "update-checker" ];
 
   build-system = with python3.pkgs; [
     setuptools
@@ -28,24 +24,24 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3.pkgs; [
-    psutil
-    requests
+    certifi
+    pyfiglet
+    questionary
     rich
+    update-checker
   ];
 
-  pythonImportsCheck = [
-    "octosuite"
-  ];
+  pythonImportsCheck = [ "octosuite" ];
 
   # Project has no tests
   doCheck = false;
 
   meta = {
     description = "Advanced GitHub OSINT framework";
-    mainProgram = "octosuite";
     homepage = "https://github.com/bellingcat/octosuite";
     changelog = "https://github.com/bellingcat/octosuite/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "octosuite";
   };
 })
