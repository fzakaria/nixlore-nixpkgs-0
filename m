From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.msticpy: relax azure-kusto-data
Date: Tue, 09 Sep 2025 08:05:27 +0000
Message-ID: <441404.patch.46e147fe4c87@nixpkgs.nixlore.dev>
In-Reply-To: <441404@nixpkgs.nixlore.dev>
References: <441404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441404/commits/46e147fe4c87fe6e989e1cc1a13b9ec8c7a9126b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msticpy/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/msticpy/default.nix b/pkgs/development/python-modules/msticpy/default.nix
index eb8a35c721e6..ef5926910aa0 100644
--- a/pkgs/development/python-modules/msticpy/default.nix
+++ b/pkgs/development/python-modules/msticpy/default.nix
@@ -50,7 +50,7 @@
 
 buildPythonPackage rec {
   pname = "msticpy";
-  version = "2.16.2.post";
+  version = "2.16.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -59,10 +59,13 @@ buildPythonPackage rec {
     owner = "microsoft";
     repo = "msticpy";
     tag = "v${version}";
-    hash = "sha256-EUZAN56EXNnAFXiBhtjsu652+K3T/qMZoWt2N1C92mU=";
+    hash = "sha256-5XARAPPTqN8bfgW6NAgVk1X9ReWtGJxyAlep9h/YqQM=";
   };
 
-  pythonRelaxDeps = [ "bokeh" ];
+  pythonRelaxDeps = [
+    "azure-kusto-data"
+    "bokeh"
+  ];
 
   build-system = [ setuptools ];
 
