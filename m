From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.bambi: 0.16.0 -> 0.17.2
Date: Fri, 16 Jan 2026 15:24:46 +0000
Message-ID: <480728.patch.fe72e206206d@nixpkgs.nixlore.dev>
In-Reply-To: <480728@nixpkgs.nixlore.dev>
References: <480728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480728/commits/fe72e206206df3a5ba69999230ec22467498a004
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bambinos/bambi/compare/0.16.0...0.17.2

Changelog: https://github.com/bambinos/bambi/releases/tag/0.17.2
---
 .../python-modules/bambi/default.nix          | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 8a947ff6ce9d..238901ec4cde 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -9,11 +9,13 @@
   setuptools-scm,
 
   # dependencies
-  arviz,
+  arviz-plots,
   formulae,
   graphviz,
+  matplotlib,
   pandas,
   pymc,
+  sparse,
 
   # tests
   blackjax,
@@ -22,16 +24,16 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bambi";
-  version = "0.16.0";
+  version = "0.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bambinos";
     repo = "bambi";
-    tag = version;
-    hash = "sha256-EKcURfC4IpLGzr5ibzVlUnRHIhwPP+kYYusW9Mk8R/s=";
+    tag = finalAttrs.version;
+    hash = "sha256-Vjv62cYDIuTLE7MxRt4Havy7DMOiMTyIixbs4LGFGGs=";
   };
 
   build-system = [
@@ -40,11 +42,13 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    arviz
+    arviz-plots
     formulae
     graphviz
+    matplotlib
     pandas
     pymc
+    sparse
   ];
 
   optional-dependencies = {
@@ -124,8 +128,8 @@ buildPythonPackage rec {
   meta = {
     description = "High-level Bayesian model-building interface";
     homepage = "https://bambinos.github.io/bambi";
-    changelog = "https://github.com/bambinos/bambi/releases/tag/${src.tag}";
+    changelog = "https://github.com/bambinos/bambi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
