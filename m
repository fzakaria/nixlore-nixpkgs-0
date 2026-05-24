From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-fx: 0.3.2 -> 0.4.0
Date: Sun, 24 May 2026 20:28:36 +0000
Message-ID: <523757.patch.42d700572637@nixpkgs.nixlore.dev>
In-Reply-To: <523757@nixpkgs.nixlore.dev>
References: <523757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523757/commits/42d700572637e3f78616104695e177bf82766584
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cielong/pyfx/releases/tag/v0.4.0
---
 pkgs/development/python-modules/python-fx/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-fx/default.nix b/pkgs/development/python-modules/python-fx/default.nix
index 310725fbbf79..c3f51a2e3936 100644
--- a/pkgs/development/python-modules/python-fx/default.nix
+++ b/pkgs/development/python-modules/python-fx/default.nix
@@ -28,24 +28,20 @@
 
 buildPythonPackage rec {
   pname = "python-fx";
-  version = "0.3.2";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cielong";
     repo = "pyfx";
     tag = "v${version}";
-    hash = "sha256-Q5ihWnoa7nf4EkrY4SgrwjaNvTva4RdW9GRbnbsPXPc=";
+    hash = "sha256-a9gKdM6InH0KP0yrDOo6W90ClMVshbVxLjtiG9yiq1s=";
   };
 
   postPatch = ''
     rm src/pyfx/model/common/jsonpath/*.py # upstream checks in generated files, remove to ensure they were regenerated
     antlr -Dlanguage=Python3 -visitor src/pyfx/model/common/jsonpath/*.g4
     rm src/pyfx/model/common/jsonpath/*.{g4,interp,tokens} # no need to install
-
-    # https://github.com/cielong/pyfx/pull/148
-    substituteInPlace src/pyfx/view/common/frame.py \
-      --replace-fail "self.__super.__init__()" "super().__init__()"
   '';
 
   pythonRelaxDeps = true;
