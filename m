From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.pypika: modernize
Date: Mon, 05 Jan 2026 15:56:16 +0000
Message-ID: <477195.patch.3bc9bc7e922d@nixpkgs.nixlore.dev>
In-Reply-To: <477195@nixpkgs.nixlore.dev>
References: <477195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477195/commits/3bc9bc7e922df105325b148b0e15552b20b15d63
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pypika/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pypika/default.nix b/pkgs/development/python-modules/pypika/default.nix
index 11fa9455b4bf..b13d5511783b 100644
--- a/pkgs/development/python-modules/pypika/default.nix
+++ b/pkgs/development/python-modules/pypika/default.nix
@@ -4,30 +4,35 @@
   fetchFromGitHub,
   parameterized,
   unittestCheckHook,
+  setuptools,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "pypika";
   version = "0.49.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kayak";
     repo = "pypika";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Lawsc19sJ3U7rCOnYvDWhWqK/J+Hd3zKG6TrhDsTtVs=";
   };
 
-  pythonImportsCheck = [ "pypika" ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     parameterized
     unittestCheckHook
   ];
 
+  pythonImportsCheck = [ "pypika" ];
+
   meta = {
     description = "Python SQL query builder";
     homepage = "https://github.com/kayak/pypika";
+    changelog = "https://github.com/kayak/pypika/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
