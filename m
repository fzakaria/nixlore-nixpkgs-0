From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.enterpriseattack: 0.1.8 -> 1.0.3
Date: Mon, 04 Aug 2025 13:48:48 +0000
Message-ID: <430932.patch.8ac4e269070e@nixpkgs.nixlore.dev>
In-Reply-To: <430932@nixpkgs.nixlore.dev>
References: <430932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430932/commits/8ac4e269070ef612ea51eaefd811047f77fa8da3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xakepnz/enterpriseattack/compare/refs/tags/v0.1.8...refs/tags/v1.0.3

Changelog: https://github.com/xakepnz/enterpriseattack/releases/tag/v.1.0.3
---
 .../python-modules/enterpriseattack/default.nix   | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/enterpriseattack/default.nix b/pkgs/development/python-modules/enterpriseattack/default.nix
index 390c891fc533..986af55e1e67 100644
--- a/pkgs/development/python-modules/enterpriseattack/default.nix
+++ b/pkgs/development/python-modules/enterpriseattack/default.nix
@@ -2,27 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   requests,
   setuptools,
+  setuptools-scm,
   ujson,
 }:
 
 buildPythonPackage rec {
   pname = "enterpriseattack";
-  version = "0.1.8";
+  version = "1.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "xakepnz";
     repo = "enterpriseattack";
-    tag = "v.${version}";
-    hash = "sha256-cxbGc9iQe94Th6MSUldI17oVCclFhUM78h1w+6KXzm4=";
+    tag = "v${version}";
+    hash = "sha256-9tEJVz6eO02/iwOHIjhcASfSd2t2W06JGzxSqepUYjk=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     requests
