From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jupyter-packaging: disable FutureWarning
Date: Wed, 02 Dec 2026 15:46:20 +0000
Message-ID: <596679.patch.1000b528678e@nixpkgs.nixlore.dev>
In-Reply-To: <596679@nixpkgs.nixlore.dev>
References: <596679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596679/commits/1000b528678e268b33c244e46b9fef7029c67293
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 116e9f56ccdbf7571273708dd4431896e317a4cd)
---
 .../python-modules/jupyter-packaging/default.nix       | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-packaging/default.nix b/pkgs/development/python-modules/jupyter-packaging/default.nix
index 9c56beb7f3a3..516cf273d441 100644
--- a/pkgs/development/python-modules/jupyter-packaging/default.nix
+++ b/pkgs/development/python-modules/jupyter-packaging/default.nix
@@ -31,9 +31,9 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     deprecation
     packaging
     setuptools
@@ -45,7 +45,11 @@ buildPythonPackage rec {
     pytest-timeout
   ];
 
-  pytestFlags = [ "-Wignore::DeprecationWarning" ];
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+    # The 'wheel' package is no longer the canonical location of the 'bdist_wheel' command, and will be removed in a future release. Please update to setuptools v70.1 or later which contains an integrated version of this command.
+    "-Wignore::FutureWarning"
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
