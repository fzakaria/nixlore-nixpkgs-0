From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pywatchman: update build-system
Date: Sun, 14 Jun 2026 11:45:03 +0000
Message-ID: <531630.patch.fb54d4a1ada0@nixpkgs.nixlore.dev>
In-Reply-To: <531630@nixpkgs.nixlore.dev>
References: <531630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531630/commits/fb54d4a1ada0ab2dfaa44fadb0f1b6028f92b2bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywatchman/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pywatchman/default.nix b/pkgs/development/python-modules/pywatchman/default.nix
index 942591cf6dfa..5f17cf68e8c4 100644
--- a/pkgs/development/python-modules/pywatchman/default.nix
+++ b/pkgs/development/python-modules/pywatchman/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   watchman,
 }:
 
 buildPythonPackage rec {
   pname = "pywatchman";
   version = "4.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -20,6 +21,8 @@ buildPythonPackage rec {
       --replace "'watchman'" "'${watchman}/bin/watchman'"
   '';
 
+  build-system = [ setuptools ];
+
   # No tests in archive
   doCheck = false;
 
