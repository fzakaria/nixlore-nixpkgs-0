From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.classify-imports: migrate to pyproject
Date: Sun, 07 Jun 2026 07:53:31 +0000
Message-ID: <529052.patch.569d438b58d0@nixpkgs.nixlore.dev>
In-Reply-To: <529052@nixpkgs.nixlore.dev>
References: <529052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529052/commits/569d438b58d0448df289dd0ec3ed8235681e4027
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/classify-imports/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/classify-imports/default.nix b/pkgs/development/python-modules/classify-imports/default.nix
index daac93e4e8f1..589015655967 100644
--- a/pkgs/development/python-modules/classify-imports/default.nix
+++ b/pkgs/development/python-modules/classify-imports/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "classify-imports";
   version = "4.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "asottile";
@@ -17,6 +18,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-f5wZfisKz9WGdq6u0rd/zg2CfMwWvQeR8xZQNbD7KfU=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "classify_imports" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
