From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nbconvert: remove superfluous pythonOlder
Date: Tue, 13 Jan 2026 13:24:21 +0000
Message-ID: <479680.patch.43f1db147396@nixpkgs.nixlore.dev>
In-Reply-To: <479680@nixpkgs.nixlore.dev>
References: <479680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479680/commits/43f1db14739695c2bfe238777475927f3b254819
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbconvert/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index 3b4b4b33aed1..e46dcae1ee8e 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchurl,
   buildPythonPackage,
-  pythonOlder,
   fetchPypi,
   hatchling,
   beautifulsoup4,
@@ -18,7 +17,6 @@
   pandocfilters,
   pygments,
   traitlets,
-  importlib-metadata,
   flaky,
   ipykernel,
   ipywidgets,
@@ -70,8 +68,7 @@ buildPythonPackage rec {
     pygments
     traitlets
   ]
-  ++ bleach.optional-dependencies.css
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ++ bleach.optional-dependencies.css;
 
   preCheck = ''
     export HOME=$(mktemp -d)
