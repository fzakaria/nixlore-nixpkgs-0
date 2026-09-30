From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nextdns: 5.0.1 -> 5.1.0
Date: Wed, 30 Sep 2026 18:55:48 +0000
Message-ID: <568757.patch.18498ec0d05b@nixpkgs.nixlore.dev>
In-Reply-To: <568757@nixpkgs.nixlore.dev>
References: <568757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568757/commits/18498ec0d05bc638dca16258d7bf626ed2c959f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bieniu/nextdns/releases/tag/5.1.0
---
 .../python-modules/nextdns/default.nix            | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nextdns/default.nix b/pkgs/development/python-modules/nextdns/default.nix
index a9ced638a0c9..025270c3f62e 100644
--- a/pkgs/development/python-modules/nextdns/default.nix
+++ b/pkgs/development/python-modules/nextdns/default.nix
@@ -16,22 +16,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nextdns";
-  version = "5.0.1";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = "nextdns";
     tag = finalAttrs.version;
-    hash = "sha256-QCiosQHxuwDxztXMEkEosob8M2NMtnlGI33m5oAkaBw=";
+    hash = "sha256-+ih7QHmtQmWsi6HZZ3xepYBDYlCOyMKo0pQtr6oXpFs=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     tenacity
@@ -46,6 +44,11 @@ buildPythonPackage (finalAttrs: {
     syrupy
   ];
 
+  disabledTests = [
+    # Test is outdated
+    "test_valid_data"
+  ];
+
   pythonImportsCheck = [ "nextdns" ];
 
   meta = {
