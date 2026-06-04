From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 12:58:42 +0000
Message-ID: <527964.patch.3a8fabbeddf9@nixpkgs.nixlore.dev>
In-Reply-To: <527964@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964/commits/3a8fabbeddf976a9dc3d574d26e2ab943b1be437
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns/package.nix                 | 12 +++++++++++-
 pkgs/development/python-modules/rns/default.nix |  5 +++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rn/rns/package.nix b/pkgs/by-name/rn/rns/package.nix
index 2392ffa84691..39ddcc3da891 100644
--- a/pkgs/by-name/rn/rns/package.nix
+++ b/pkgs/by-name/rn/rns/package.nix
@@ -1 +1,11 @@
-{ python3Packages }: with python3Packages; toPythonApplication rns
+{
+  lib,
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication (
+  python3Packages.rns.overridePythonAttrs (old: {
+    dependencies = old.dependencies ++ lib.concatAttrValues old.optional-dependencies;
+    dontUsePythonCatchConflicts = true;
+  })
+)
diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 2ab0dc34895e..be0155836694 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   netifaces,
   pyserial,
+  lxmf,
   replaceVars,
   setuptools,
   versionCheckHook,
@@ -40,6 +41,10 @@ buildPythonPackage (finalAttrs: {
     pyserial
   ];
 
+  optional-dependencies = {
+    lxmf = [ lxmf ];
+  };
+
   pythonImportsCheck = [ "RNS" ];
 
   nativeCheckInputs = [ versionCheckHook ];
