From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rns: add optional dependency lxmf
Date: Thu, 04 Jun 2026 19:23:25 +0000
Message-ID: <528085.patch.55e1858f04d9@nixpkgs.nixlore.dev>
In-Reply-To: <528085@nixpkgs.nixlore.dev>
References: <528085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528085/commits/55e1858f04d9b2ce28af2e2888299146285e1245
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns/package.nix               | 21 ++++++++++++++++++-
 .../python-modules/lxmf/default.nix           | 12 ++++++++++-
 2 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rn/rns/package.nix b/pkgs/by-name/rn/rns/package.nix
index 2392ffa84691..b8d2c34c937b 100644
--- a/pkgs/by-name/rn/rns/package.nix
+++ b/pkgs/by-name/rn/rns/package.nix
@@ -1 +1,20 @@
-{ python3Packages }: with python3Packages; toPythonApplication rns
+{
+  python3Packages,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      lxmf = super.lxmf.override {
+        propagateRns = false;
+      };
+    }
+  );
+in
+pythonPackages.toPythonApplication (
+  pythonPackages.rns.overridePythonAttrs (old: {
+    dependencies = old.dependencies ++ [
+      pythonPackages.lxmf
+    ];
+  })
+)
diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index 1f960e7383f7..81de08cf79c3 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  # rns optionally depends on lxmf but we can't have two versions of rns in a closure
+  propagateRns ? false,
   qrcode,
   rns,
   setuptools,
@@ -25,14 +27,22 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [ "rns" ];
 
+  buildInputs = lib.optionals (!propagateRns) [
+    rns
+  ];
+
   dependencies = [
     qrcode
+  ]
+  ++ lib.optionals propagateRns [
     rns
   ];
 
   pythonImportsCheck = [ "LXMF" ];
 
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeCheckInputs = lib.optionals propagateRns [
+    versionCheckHook
+  ];
 
   meta = {
     description = "Lightweight Extensible Message Format for Reticulum";
