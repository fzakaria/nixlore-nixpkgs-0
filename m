From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.diffimg: use pytestCheckHook
Date: Sun, 09 Aug 2026 03:11:05 +0000
Message-ID: <550680.patch.72413c352b68@nixpkgs.nixlore.dev>
In-Reply-To: <550680@nixpkgs.nixlore.dev>
References: <550680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550680/commits/72413c352b6823d846b95745b96e5b6001802cfa
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffimg/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diffimg/default.nix b/pkgs/development/python-modules/diffimg/default.nix
index 1a9e84040cc8..2910e6ecf7c5 100644
--- a/pkgs/development/python-modules/diffimg/default.nix
+++ b/pkgs/development/python-modules/diffimg/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pillow,
-  unittestCheckHook,
+  pytestCheckHook,
   pythonAtLeast,
   setuptools,
 }:
@@ -39,7 +39,9 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "diffimg" ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  enabledTestPaths = [ "diffimg/test.py" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Differentiate images in python - get a ratio or percentage difference, and generate a diff image";
