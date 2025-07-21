From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.backtesting: drop superfluous setuptools-git dependency
Date: Mon, 21 Jul 2025 19:20:16 +0000
Message-ID: <427223.patch.00e718567a9f@nixpkgs.nixlore.dev>
In-Reply-To: <427223@nixpkgs.nixlore.dev>
References: <427223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427223/commits/00e718567a9fd6436fb3f72296708dc9b26633f1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/backtesting/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backtesting/default.nix b/pkgs/development/python-modules/backtesting/default.nix
index 30465758ac29..3a14296d4fd2 100644
--- a/pkgs/development/python-modules/backtesting/default.nix
+++ b/pkgs/development/python-modules/backtesting/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   setuptools,
   setuptools-scm,
-  setuptools-git,
   numpy,
   pandas,
   bokeh,
@@ -20,10 +19,14 @@ buildPythonPackage rec {
     hash = "sha256-c4od7ij8U98u2jXqLy0aHDfdugHfFCI/yeh9gKHvvC4=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'setuptools_git'," ""
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
-    setuptools-git
   ];
 
   dependencies = [
