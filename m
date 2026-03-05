From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.ddgs: modernize
Date: Thu, 05 Mar 2026 00:37:01 +0000
Message-ID: <496738.patch.f90b25201882@nixpkgs.nixlore.dev>
In-Reply-To: <496738@nixpkgs.nixlore.dev>
References: <496738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496738/commits/f90b252018821a9afb2b4db784179af80b12976d
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replaced `rec` by `finalAttrs`
- sorted inputs and dependencies alphabeticaly
---
 .../python-modules/ddgs/default.nix           | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
index f256d2137c3f..5e712ce28a76 100644
--- a/pkgs/development/python-modules/ddgs/default.nix
+++ b/pkgs/development/python-modules/ddgs/default.nix
@@ -1,18 +1,18 @@
 {
-  lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
   click,
-  lxml,
-  versionCheckHook,
-  primp,
   fastapi,
+  fetchFromGitHub,
+  lib,
+  lxml,
   mcp,
+  primp,
+  setuptools,
   uvicorn,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ddgs";
   version = "9.11.4";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "ddgs";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+UefNpWKq1Rcm90M+hQavEORYZF4FWC1FzH7TfAH6WA=";
   };
 
@@ -49,8 +49,8 @@ buildPythonPackage rec {
     description = "A metasearch library that aggregates results from diverse web search services";
     mainProgram = "ddgs";
     homepage = "https://github.com/deedy5/ddgs";
-    changelog = "https://github.com/deedy5/ddgs/releases/tag/${src.tag}";
+    changelog = "https://github.com/deedy5/ddgs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drawbu ];
   };
-}
+})
