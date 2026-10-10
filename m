From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomelcloudhome: 0.2.3 -> 0.2.4
Date: Sat, 10 Oct 2026 11:32:11 +0000
Message-ID: <572457.patch.d05cf1469aab@nixpkgs.nixlore.dev>
In-Reply-To: <572457@nixpkgs.nixlore.dev>
References: <572457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572457/commits/d05cf1469aab3e1aa0a326f2c1d5c6fee1b22ab9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/aiomelcloudhome/compare/v0.2.3...v0.2.4

Changelog: https://github.com/erwindouna/aiomelcloudhome/releases/tag/v0.2.4
---
 .../python-modules/aiomelcloudhome/default.nix    | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiomelcloudhome/default.nix b/pkgs/development/python-modules/aiomelcloudhome/default.nix
index e140e31d1653..6c4999e75f86 100644
--- a/pkgs/development/python-modules/aiomelcloudhome/default.nix
+++ b/pkgs/development/python-modules/aiomelcloudhome/default.nix
@@ -1,32 +1,35 @@
 {
   lib,
+  aiohttp,
+  aresponses,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  aiohttp,
   pydantic,
-  tenacity,
-  yarl,
-  aresponses,
+  pyprojectVersionPatchHook,
   pytest-cov-stub,
   pytestCheckHook,
   syrupy,
+  tenacity,
+  yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomelcloudhome";
-  version = "0.2.3";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "aiomelcloudhome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2hNQszldugWwbow/mf5QFH0dUjZnqT6Q9EawzEgQafw=";
+    hash = "sha256-epGyC9Ur6+UnccXjlTg6JZDTA0muDbbQrf9sy4+wJJQ=";
   };
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     pydantic
