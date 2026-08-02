From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghp-import: migrate to pyproject
Date: Sun, 02 Aug 2026 00:25:04 +0000
Message-ID: <548271.patch.aec0df4e8666@nixpkgs.nixlore.dev>
In-Reply-To: <548271@nixpkgs.nixlore.dev>
References: <548271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548271/commits/aec0df4e8666f59ee1f082e7cd409c0d80064e34
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghp-import/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghp-import/default.nix b/pkgs/development/python-modules/ghp-import/default.nix
index 44140115464d..9314aee9a9a3 100644
--- a/pkgs/development/python-modules/ghp-import/default.nix
+++ b/pkgs/development/python-modules/ghp-import/default.nix
@@ -3,19 +3,22 @@
   buildPythonPackage,
   fetchPypi,
   python-dateutil,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ghp-import";
   version = "2.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-nFNcTGEZPC34hxIiVn1/1+UBTYNfl9x7dDkGniQT00M=";
   };
 
-  propagatedBuildInputs = [ python-dateutil ];
+  build-system = [ setuptools ];
+
+  dependencies = [ python-dateutil ];
 
   # Does not include any unit tests
   doCheck = false;
