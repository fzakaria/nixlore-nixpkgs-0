From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.gpxpy: migrate to pyproject
Date: Sat, 08 Aug 2026 17:45:32 +0000
Message-ID: <550539.patch.a52d611749d5@nixpkgs.nixlore.dev>
In-Reply-To: <550539@nixpkgs.nixlore.dev>
References: <550539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550539/commits/a52d611749d56c029d68620ac5611a7ae42175b0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpxpy/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gpxpy/default.nix b/pkgs/development/python-modules/gpxpy/default.nix
index 582a3119a557..b4b3c2913232 100644
--- a/pkgs/development/python-modules/gpxpy/default.nix
+++ b/pkgs/development/python-modules/gpxpy/default.nix
@@ -4,12 +4,14 @@
   buildPythonPackage,
   python,
   lxml,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "gpxpy";
   version = "1.6.2";
-  format = "setuptools";
+
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tkrajina";
@@ -18,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-s65k0u4LIwHX9RJMJIYMkNS4/Z0wstzqYVPAjydo2iI=";
   };
 
-  propagatedBuildInputs = [ lxml ];
+  build-system = [ setuptools ];
+
+  dependencies = [ lxml ];
 
   checkPhase = ''
     ${python.interpreter} -m unittest test
