From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: 5.1.10 -> 5.1.11
Date: Tue, 11 Aug 2026 22:24:16 +0000
Message-ID: <551648.patch.2f59d25ece8f@nixpkgs.nixlore.dev>
In-Reply-To: <551648@nixpkgs.nixlore.dev>
References: <551648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551648/commits/2f59d25ece8f8e116fcf6cc60343998fe8b9c3ff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ThePorgs/Exegol/compare/5.1.10...5.1.11

Changelog: https://github.com/ThePorgs/Exegol/releases/tag/5.1.11
---
 pkgs/by-name/ex/exegol/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 43ac070e546e..a4e3026ab0cf 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -6,7 +6,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "exegol";
-  version = "5.1.10";
+  version = "5.1.11";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ThePorgs";
     repo = "Exegol";
     tag = finalAttrs.version;
-    hash = "sha256-iyzTBZHOzr6CfZDqHvycdWZply/BXH7kESaO5pDLBMY=";
+    hash = "sha256-FI6lBJkJqmDexfxOWOa4tFe06tOFmUezy7OoDqXQN24=";
   };
 
   build-system = with python3Packages; [ pdm-backend ];
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "argcomplete"
     "cryptography"
+    "docker"
     "pydantic"
     "requests"
     "rich"
@@ -42,17 +43,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
       requests
       rich
       supabase
-    ]
-    ++ pyjwt.optional-dependencies.crypto
-    ++ [ xhost ]
-    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
       tzlocal
-    ];
-
-  doCheck = true;
+      xhost
+    ]
+    ++ pyjwt.optional-dependencies.crypto;
 
   pythonImportsCheck = [ "exegol" ];
 
+  # No relevant python tests nor --version flag
+  doCheck = false;
+
   meta = {
     description = "Fully featured and community-driven hacking environment";
     longDescription = ''
