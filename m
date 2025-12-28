From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.consolekit: add optional-dependencies
Date: Sun, 28 Dec 2025 00:32:41 +0000
Message-ID: <474680.patch.04db830a11b7@nixpkgs.nixlore.dev>
In-Reply-To: <474680@nixpkgs.nixlore.dev>
References: <474680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474680/commits/04db830a11b7b2b08012b480960b559500033540
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/consolekit/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/consolekit/default.nix b/pkgs/development/python-modules/consolekit/default.nix
index fbea830983a8..e69d6d14982c 100644
--- a/pkgs/development/python-modules/consolekit/default.nix
+++ b/pkgs/development/python-modules/consolekit/default.nix
@@ -1,13 +1,14 @@
 {
-  buildPythonPackage,
-  fetchPypi,
   lib,
-  flit-core,
+  buildPythonPackage,
   click,
   colorama,
   deprecation-alias,
   domdf-python-tools,
+  fetchPypi,
+  flit-core,
   mistletoe,
+  psutil,
   typing-extensions,
 }:
 
@@ -32,6 +33,10 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  optional-dependencies = {
+    terminals = [ psutil ];
+  };
+
   pythonImportsCheck = [ "consolekit" ];
 
   meta = {
