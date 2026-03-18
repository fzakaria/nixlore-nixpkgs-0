From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.traceerite: exclude torch tests
Date: Wed, 18 Mar 2026 12:37:16 +0000
Message-ID: <501006.patch.8a7f0b2d2410@nixpkgs.nixlore.dev>
In-Reply-To: <501006@nixpkgs.nixlore.dev>
References: <501006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501006/commits/8a7f0b2d2410f09579d7136e704862689cec462e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracerite is a traceback rendering library that relies on torch for
testing its tensor rendering at build time.

Depending on torch however includes a long and expensive dependency chain
that isn't quite worth the hassle.
---
 pkgs/development/python-modules/tracerite/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
index cef7d5ce190d..0292b7e41a7e 100644
--- a/pkgs/development/python-modules/tracerite/default.nix
+++ b/pkgs/development/python-modules/tracerite/default.nix
@@ -7,7 +7,7 @@
   html5tagger,
   pytestCheckHook,
   beautifulsoup4,
-  torch,
+  numpy,
 }:
 
 buildPythonPackage rec {
@@ -34,11 +34,16 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     beautifulsoup4
-    torch
+    numpy
   ];
 
   pythonImportsCheck = [ "tracerite" ];
 
+  disabledTestPaths = [
+    # requiring torch to test tensor rendering in tracebacks is too expensive
+    "tests/test_inspector_torch.py"
+  ];
+
   meta = {
     description = "Tracebacks for Humans in Jupyter notebooks";
     homepage = "https://github.com/sanic-org/tracerite";
