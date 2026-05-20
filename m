From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pymc: 6.1.0 -> 6.2.0
Date: Wed, 20 May 2026 22:11:08 +0000
Message-ID: <522401.patch.cecdbd892c16@nixpkgs.nixlore.dev>
In-Reply-To: <522401@nixpkgs.nixlore.dev>
References: <522401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522401/commits/cecdbd892c164757db17299cd280ebd291df422f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/v6.1.0...v6.2.0

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v6.2.0
---
 pkgs/development/python-modules/pymc/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index faf1a2023138..639c3608d597 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymc";
-  version = "6.1.0";
+  version = "6.2.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-veJ42myRo23JXh33qC1OXxiGVI0VAARuYKVs7ObFr+Q=";
+    hash = "sha256-90Ui3hiLzU0apYq6YNuAYbqd2JOZ3J7XMh+Lu+C729w=";
   };
 
   build-system = [
@@ -38,6 +38,10 @@ buildPythonPackage (finalAttrs: {
     versioneer
   ];
 
+  pythonRelaxDeps = [
+    "cachetools"
+    "pytensor"
+  ];
   dependencies = [
     arviz
     cachetools
