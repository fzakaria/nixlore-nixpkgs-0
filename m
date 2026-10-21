From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.avidtools: add missing dependencies
Date: Wed, 21 Oct 2026 09:51:58 +0000
Message-ID: <576759.patch.282abb91fdc6@nixpkgs.nixlore.dev>
In-Reply-To: <576759@nixpkgs.nixlore.dev>
References: <576759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576759/commits/282abb91fdc694fc3a6bd461f819bd078ae1a6d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avidtools/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/avidtools/default.nix b/pkgs/development/python-modules/avidtools/default.nix
index 3ac742c677a8..47a837159b98 100644
--- a/pkgs/development/python-modules/avidtools/default.nix
+++ b/pkgs/development/python-modules/avidtools/default.nix
@@ -1,8 +1,11 @@
 {
   lib,
+  beautifulsoup4,
   buildPythonPackage,
   fetchPypi,
+  lxml,
   nvdlib,
+  openai,
   poetry-core,
   pydantic,
   pythonOlder,
@@ -21,10 +24,18 @@ buildPythonPackage rec {
     hash = "sha256-sx+g3yBJ478C8L2IhO1iYIzubsP6kTA2sCts3nwF23E=";
   };
 
+  pythonRelaxDeps = [
+    "lxml"
+    "openai"
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
+    beautifulsoup4
+    lxml
     nvdlib
+    openai
     pydantic
     typing-extensions
   ];
