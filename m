From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.stamina: migrate to finalAttrs
Date: Mon, 23 Nov 2026 10:44:43 +0000
Message-ID: <592071.patch.8ba9698c1a94@nixpkgs.nixlore.dev>
In-Reply-To: <592071@nixpkgs.nixlore.dev>
References: <592071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592071/commits/8ba9698c1a94789b0f710b4c96b6aaa9cb4a7233
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stamina/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/stamina/default.nix b/pkgs/development/python-modules/stamina/default.nix
index 7465884a8436..9e8694accf42 100644
--- a/pkgs/development/python-modules/stamina/default.nix
+++ b/pkgs/development/python-modules/stamina/default.nix
@@ -11,7 +11,7 @@
   tenacity,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "stamina";
   version = "26.2.0";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "stamina";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-lwE9bxGPy/AI5uxPJ4DL3EuO43t2pOLJ5jZIg/8+31Y=";
   };
 
@@ -29,9 +29,7 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  dependencies = [
-    tenacity
-  ];
+  dependencies = [ tenacity ];
 
   nativeCheckInputs = [
     anyio
@@ -44,8 +42,8 @@ buildPythonPackage rec {
   meta = {
     description = "Production-grade retries for Python";
     homepage = "https://github.com/hynek/stamina";
-    changelog = "https://github.com/hynek/stamina/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/hynek/stamina/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
