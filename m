From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyelectra: enable tests
Date: Sat, 31 Oct 2026 13:47:57 +0000
Message-ID: <581410.patch.08fbec38f78b@nixpkgs.nixlore.dev>
In-Reply-To: <581410@nixpkgs.nixlore.dev>
References: <581410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581410/commits/08fbec38f78bb7a41d2df5425f8dbc06ee3b6e2d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyelectra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyelectra/default.nix b/pkgs/development/python-modules/pyelectra/default.nix
index fac7be08981c..201de2b0c55e 100644
--- a/pkgs/development/python-modules/pyelectra/default.nix
+++ b/pkgs/development/python-modules/pyelectra/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -22,10 +23,9 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ aiohttp ];
 
-  pythonImportsCheck = [ "electrasmart" ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  # upstream has no tests
-  doCheck = false;
+  pythonImportsCheck = [ "electrasmart" ];
 
   meta = {
     changelog = "https://github.com/jafar-atili/pyElectra/releases/tag/${finalAttrs.src.tag}";
