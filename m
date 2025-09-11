From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python313Packages.regex: set pyproject = true
Date: Thu, 11 Sep 2025 16:38:39 +0000
Message-ID: <442086.patch.ac884f01906e@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/ac884f01906e24a07968897c407723588b60bd8f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/regex/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index 6f80c6add76d..4de467cc8a8d 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -3,21 +3,21 @@
   buildPythonPackage,
   fetchPypi,
   python,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "regex";
   version = "2025.7.34";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-nq2XZSF6/QSoaCLfzU7SdH3+Qm6IfaQTsV/wrCRX4ho=";
   };
 
+  build-system = [ setuptools ];
+
   checkPhase = ''
     ${python.interpreter} -m unittest
   '';
