From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.regex: set pyproject = true
Date: Wed, 03 Sep 2025 00:15:13 +0000
Message-ID: <439748.patch.48da58cef040@nixpkgs.nixlore.dev>
In-Reply-To: <439748@nixpkgs.nixlore.dev>
References: <439748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439748/commits/48da58cef040182fa40d1418aabaf8b78a86ecda
X-GitHub-Login: SuperSandro2000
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
