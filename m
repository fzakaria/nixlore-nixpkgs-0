From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.python-sat: 1.8.dev20 -> 1.8.dev24
Date: Tue, 16 Sep 2025 08:52:33 +0000
Message-ID: <443368.patch.b921ac91d154@nixpkgs.nixlore.dev>
In-Reply-To: <443368@nixpkgs.nixlore.dev>
References: <443368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443368/commits/b921ac91d1541d89826722bc79809ddde354280c
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-sat/default.nix            | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index 7ff726cb5daf..4624eb5cb6ef 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage rec {
   pname = "python-sat";
-  version = "1.8.dev20";
+  version = "1.8.dev24";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -17,17 +17,9 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "python_sat";
-    hash = "sha256-8uUi6DtPVh/87EWSgTtGq7UhAs+Glw8KARPkK3ukeMg=";
+    hash = "sha256-f9NnaPcHdNNInWTvpkg91ieaYejJ29kAAOLcbnbDmM0=";
   };
 
-  # Fix hard-coded g++ reference for darwin, where stdenv uses clang
-  # FIXME: remove once https://github.com/pysathq/pysat/pull/204 is merged and
-  # has hit PyPI
-  postPatch = ''
-    substituteInPlace solvers/patches/glucose421.patch \
-      --replace-fail "+CXX      := g++" "+CXX      := c++"
-  '';
-
   preBuild = ''
     export MAKEFLAGS="-j$NIX_BUILD_CORES"
   '';
