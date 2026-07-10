From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] python3Packages.drf-standardized-errors: 0.15.0 -> 0.16.0
Date: Fri, 10 Jul 2026 13:54:40 +0000
Message-ID: <540351.patch.82ab69a7c0f0@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/82ab69a7c0f0f7f0fddf38084b2618f9aa673185
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ghazi-git/drf-standardized-errors/compare/v0.15.0...v0.16.0

Changelog: https://github.com/ghazi-git/drf-standardized-errors/releases/tag/v0.16.0
---
 .../drf-standardized-errors/default.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/drf-standardized-errors/default.nix b/pkgs/development/python-modules/drf-standardized-errors/default.nix
index e1b116229d15..689f17b01d94 100644
--- a/pkgs/development/python-modules/drf-standardized-errors/default.nix
+++ b/pkgs/development/python-modules/drf-standardized-errors/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   flit-core,
   django,
   djangorestframework,
@@ -13,16 +12,17 @@
   django-filter,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "drf-standardized-errors";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ghazi-git";
     repo = "drf-standardized-errors";
-    tag = "v${version}";
-    hash = "sha256-OM1bTqM3yQSPuerTrq5FKTf5eKpZsF6/QgupMtnnT4Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M1wJIsrs4cimtG3bJloIycHnogEPFpvDRD+3u7Th9uQ=";
   };
 
   build-system = [ flit-core ];
@@ -51,8 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Standardize your DRF API error responses";
     homepage = "https://github.com/ghazi-git/drf-standardized-errors";
-    changelog = "https://github.com/ghazi-git/drf-standardized-errors/releases/tag/${src.tag}";
+    changelog = "https://github.com/ghazi-git/drf-standardized-errors/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ erictapen ];
   };
-}
+})
