From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.lxmf: add `passthru.withoutRns`
Date: Wed, 24 Jun 2026 20:57:37 +0000
Message-ID: <535074.patch.a6371bc18508@nixpkgs.nixlore.dev>
In-Reply-To: <535074@nixpkgs.nixlore.dev>
References: <535074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535074/commits/a6371bc185081a5e9683632730551c52d298144a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/lxmf/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index 250aa3174f69..a9d2a5afd1a0 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -2,9 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  # rns optionally depends on lxmf but we can't have two versions of rns in a closure
-  propagateRns ? false,
   qrcode,
+  lxmf,
   rns,
   setuptools,
   versionCheckHook,
@@ -25,22 +24,20 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  buildInputs = lib.optionals (!propagateRns) [
-    rns
-  ];
+  buildInputs = [ rns ];
 
   dependencies = [
     qrcode
-  ]
-  ++ lib.optionals propagateRns [
     rns
   ];
 
   pythonImportsCheck = [ "LXMF" ];
+  nativeCheckInputs = [ versionCheckHook ];
 
-  nativeCheckInputs = lib.optionals propagateRns [
-    versionCheckHook
-  ];
+  passthru.withoutRns = lxmf.overridePythonAttrs (old: {
+    dependencies = builtins.filter (dep: dep != rns) (old.dependencies or [ ]);
+    nativeCheckInputs = [];
+  });
 
   meta = {
     description = "Lightweight Extensible Message Format for Reticulum";
