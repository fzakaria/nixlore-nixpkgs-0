From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.marko: migrate to finalAttrs
Date: Fri, 05 Jun 2026 18:44:17 +0000
Message-ID: <528533.patch.cf9e74000287@nixpkgs.nixlore.dev>
In-Reply-To: <528533@nixpkgs.nixlore.dev>
References: <528533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528533/commits/cf9e74000287703fc0908628a11d2e57d6168a25
X-GitHub-Login: 9128hotel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marko/default.nix          | 35 +++++++------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/marko/default.nix b/pkgs/development/python-modules/marko/default.nix
index b2bfef6a1175..87c8886c0792 100644
--- a/pkgs/development/python-modules/marko/default.nix
+++ b/pkgs/development/python-modules/marko/default.nix
@@ -2,14 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  objprint,
   pdm-backend,
   pygments,
-  objprint,
-  python-slugify,
   pytestCheckHook,
+  python-slugify,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "marko";
   version = "2.2.3";
   pyproject = true;
@@ -17,41 +17,30 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "frostming";
     repo = "marko";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-EuLir4Nws39B3onmWnnvEzp5W8934K89/WHOVHxVVKM=";
   };
 
-  build-system = [
-    pdm-backend
-  ];
+  build-system = [ pdm-backend ];
 
   optional-dependencies = {
-    codehilite = [
-      pygments
-    ];
-    repr = [
-      objprint
-    ];
-    toc = [
-      python-slugify
-    ];
+    codehilite = [ pygments ];
+    repr = [ objprint ];
+    toc = [ python-slugify ];
   };
 
-  pythonImportsCheck = [
-    "marko"
-  ];
+  pythonImportsCheck = [ "marko" ];
 
   nativeCheckInputs = [
     pytestCheckHook
   ]
-  ++ optional-dependencies.toc
-  ++ optional-dependencies.codehilite;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   meta = {
-    changelog = "https://github.com/frostming/marko/blob/${src.tag}/CHANGELOG.md";
     description = "Markdown parser with high extensibility";
     homepage = "https://github.com/frostming/marko";
+    changelog = "https://github.com/frostming/marko/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
