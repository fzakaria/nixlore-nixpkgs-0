From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.snowballstemmer: migrate to pyproject
Date: Sat, 06 Jun 2026 22:05:10 +0000
Message-ID: <528957.patch.07e9d21d6211@nixpkgs.nixlore.dev>
In-Reply-To: <528957@nixpkgs.nixlore.dev>
References: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957/commits/07e9d21d621102fb11706e8d76bc5973a5d930c8
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snowballstemmer/default.nix        | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/snowballstemmer/default.nix b/pkgs/development/python-modules/snowballstemmer/default.nix
index 7b46a7035e31..489bde2bbc2e 100644
--- a/pkgs/development/python-modules/snowballstemmer/default.nix
+++ b/pkgs/development/python-modules/snowballstemmer/default.nix
@@ -1,25 +1,28 @@
 {
   lib,
   buildPythonPackage,
-  pystemmer,
   fetchPypi,
+  setuptools,
+  pystemmer,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "snowballstemmer";
   version = "3.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     sha256 = "sha256-4Hu8VKDXmP5gEKEjmEIuYqi/u6lcOU/QlW71jLTT4mA=";
   };
 
+  build-system = [ setuptools ];
+
+  dependencies = [ pystemmer ];
+
   # No tests included
   doCheck = false;
 
-  propagatedBuildInputs = [ pystemmer ];
-
   meta = {
     description = "16 stemmer algorithms (15 + Poerter English stemmer) generated from Snowball algorithms";
     homepage = "https://snowballstem.org/";
