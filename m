From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.datalad-gooey: disable broken test on python 3.14
Date: Tue, 13 Jan 2026 23:57:09 +0000
Message-ID: <479872.patch.e03e08c9b0ac@nixpkgs.nixlore.dev>
In-Reply-To: <479872@nixpkgs.nixlore.dev>
References: <479872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479872/commits/e03e08c9b0aca6abadfe071acd6514ce93be2f37
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad-gooey/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
index aa3fbd19957e..df045bd99945 100644
--- a/pkgs/development/python-modules/datalad-gooey/default.nix
+++ b/pkgs/development/python-modules/datalad-gooey/default.nix
@@ -3,6 +3,7 @@
   lib,
   git,
   fetchFromGitHub,
+  pythonAtLeast,
   setuptools,
   git-annex,
   pyside6,
@@ -55,6 +56,10 @@ buildPythonPackage {
     git-annex
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    "test_lsfiles"
+  ];
+
   pythonImportsCheck = [ "datalad_gooey" ];
 
   meta = {
