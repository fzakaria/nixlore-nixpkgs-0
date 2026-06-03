From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] python3Packages.lxmf: 1.0.0 -> 1.0.1
Date: Wed, 03 Jun 2026 06:18:15 +0000
Message-ID: <527424.patch.5adf1dc24b65@nixpkgs.nixlore.dev>
In-Reply-To: <527424@nixpkgs.nixlore.dev>
References: <527424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527424/commits/5adf1dc24b65e469b42ac6e5641f870fad494cfd
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxmf/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index fe6f2b50d2a8..81d79182ead4 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -4,11 +4,12 @@
   fetchFromGitHub,
   rns,
   setuptools,
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "lxmf";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,18 +17,19 @@ buildPythonPackage (finalAttrs: {
     owner = "markqvist";
     repo = "lxmf";
     tag = finalAttrs.version;
-    hash = "sha256-ohbZSpjIyCiiwXUjvr0UBXKN4OScdTzxx5QimPWnCAI=";
+    hash = "sha256-Lx7eG7idbqjJrOE15/OJ8kh++4STQHxNVMTRVXdAEYE=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ rns ];
+  pythonRelaxDeps = [ "rns" ];
 
-  # Module has no tests
-  doCheck = false;
+  dependencies = [ rns ];
 
   pythonImportsCheck = [ "LXMF" ];
 
+  nativeCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Lightweight Extensible Message Format for Reticulum";
     homepage = "https://github.com/markqvist/lxmf";
