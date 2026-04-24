From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.multitasking: modernize
Date: Fri, 24 Apr 2026 23:53:24 +0000
Message-ID: <513231.patch.b32c930a3105@nixpkgs.nixlore.dev>
In-Reply-To: <513231@nixpkgs.nixlore.dev>
References: <513231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513231/commits/b32c930a31050d147c17e7634243e2f374befc4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/multitasking/default.nix        | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/multitasking/default.nix b/pkgs/development/python-modules/multitasking/default.nix
index ef8541f93002..dc22c33d6116 100644
--- a/pkgs/development/python-modules/multitasking/default.nix
+++ b/pkgs/development/python-modules/multitasking/default.nix
@@ -2,26 +2,30 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "multitasking";
   version = "0.0.13";
-  format = "setuptools";
+  pyproject = true;
 
-  # GitHub source releases aren't tagged
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-2Ja134d8nKXu3b8OWZQSRpTWy1NaummPsjNExwJRVaE=";
   };
 
+  build-system = [ setuptools ];
+
   doCheck = false; # No tests included
+
   pythonImportsCheck = [ "multitasking" ];
 
   meta = {
     description = "Non-blocking Python methods using decorators";
     homepage = "https://github.com/ranaroussi/multitasking";
+    changelog = "https://github.com/ranaroussi/multitasking/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
