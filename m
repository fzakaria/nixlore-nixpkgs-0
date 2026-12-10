From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fjaraskupan: 2.3.4 -> 2.3.5
Date: Thu, 10 Dec 2026 08:00:07 +0000
Message-ID: <600215.patch.6fbf2c1a0be3@nixpkgs.nixlore.dev>
In-Reply-To: <600215@nixpkgs.nixlore.dev>
References: <600215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600215/commits/6fbf2c1a0be3fb8d22615a78285403d20196909d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elupus/fjaraskupan/releases/tag/2.3.5
---
 .../python-modules/fjaraskupan/default.nix         | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fjaraskupan/default.nix b/pkgs/development/python-modules/fjaraskupan/default.nix
index 8b3f5adbbc98..85840448c6e9 100644
--- a/pkgs/development/python-modules/fjaraskupan/default.nix
+++ b/pkgs/development/python-modules/fjaraskupan/default.nix
@@ -1,27 +1,31 @@
 {
   lib,
-  bleak,
   bleak-retry-connector,
+  bleak,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   pytest-mock,
   pytestCheckHook,
-  setuptools,
+  uv-dynamic-versioning,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "fjaraskupan";
-  version = "2.3.4";
+  version = "2.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "fjaraskupan";
     tag = finalAttrs.version;
-    hash = "sha256-0rJoUQYexB+4ehOXKa1aca401E7opDtdoBmIW/2uOOE=";
+    hash = "sha256-iXYUSFuHubMhUz0xS5cH44dGWee9t7qLlCGc54IDTIg=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
 
   dependencies = [
     bleak
