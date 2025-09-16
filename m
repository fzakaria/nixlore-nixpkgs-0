From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-sat: switch to fetchPypi
Date: Tue, 16 Sep 2025 08:52:31 +0000
Message-ID: <443368.patch.3f2c25adcf8e@nixpkgs.nixlore.dev>
In-Reply-To: <443368@nixpkgs.nixlore.dev>
References: <443368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443368/commits/3f2c25adcf8e8af0cfa28b738fdc0dcfaceefe04
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- match the version numbering used on PyPI
- since releases are not tagged in the upstream git repo, this way the
automatic update script should work
---
 .../python-modules/python-sat/default.nix         | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index 8b6e8716a56b..6db040811517 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -1,21 +1,20 @@
 {
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   lib,
   six,
   pypblib,
   pytestCheckHook,
 }:
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "python-sat";
-  version = "0.1.8.dev20";
+  version = "1.8.dev20";
   format = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "pysathq";
-    repo = "pysat";
-    rev = "d94f51e5eff2feef35abbc25480659eafa615cc0"; # upstream does not tag releases
-    hash = "sha256-fKZcdEVuqpv8jWnK8Cr1UJ7szJqXivK6x3YPYHH5ccI=";
+  src = fetchPypi {
+    inherit version;
+    pname = "python_sat";
+    hash = "sha256-8uUi6DtPVh/87EWSgTtGq7UhAs+Glw8KARPkK3ukeMg=";
   };
 
   # Build SAT solver backends in parallel and fix hard-coded g++ reference for
