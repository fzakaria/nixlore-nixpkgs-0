From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rdflib: patch a test instead of skipping
Date: Fri, 24 Oct 2025 10:13:26 +0000
Message-ID: <455190.patch.30a4fcbaad6b@nixpkgs.nixlore.dev>
In-Reply-To: <455190@nixpkgs.nixlore.dev>
References: <455190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455190/commits/30a4fcbaad6b2e6cca9bfc1499bfed7fa03a6aca
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has resolved this, better patch it.
Otherwise we risk of keeping to skip the test forever.
---
 pkgs/development/python-modules/rdflib/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdflib/default.nix b/pkgs/development/python-modules/rdflib/default.nix
index 07c57be63ef0..7c0884f08dd5 100644
--- a/pkgs/development/python-modules/rdflib/default.nix
+++ b/pkgs/development/python-modules/rdflib/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pythonOlder,
 
   # builds
@@ -38,6 +39,12 @@ buildPythonPackage rec {
     tag = version;
     hash = "sha256-FisMiBTiL6emJS0d7UmlwGUzayA+CME5GGWgw/owfhc=";
   };
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/RDFLib/rdflib/commit/0ab817f86b5733c9a3b4ede7ef065b8d79e53fc5.diff";
+      hash = "sha256-+yWzQ3MyH0wihgiQRMMXV/FpG8WlXaIBhpsDF4e3rbY=";
+    })
+  ];
 
   build-system = [ poetry-core ];
 
@@ -66,8 +73,6 @@ buildPythonPackage rec {
     # requires network access
     "rdflib/__init__.py::rdflib"
     "test/jsonld/test_onedotone.py::test_suite"
-    # https://github.com/RDFLib/rdflib/issues/3274
-    "test/test_sparql/test_translate_algebra.py::test_roundtrip"
   ];
 
   disabledTests = [
