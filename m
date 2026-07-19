From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deep-chainmap: enable tests
Date: Sun, 19 Jul 2026 23:35:38 +0000
Message-ID: <543651.patch.c75380525616@nixpkgs.nixlore.dev>
In-Reply-To: <543651@nixpkgs.nixlore.dev>
References: <543651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543651/commits/c7538052561677dbae881176b16e8abb57f5f953
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deep-chainmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deep-chainmap/default.nix b/pkgs/development/python-modules/deep-chainmap/default.nix
index be67bf1198f1..f022e781c8fd 100644
--- a/pkgs/development/python-modules/deep-chainmap/default.nix
+++ b/pkgs/development/python-modules/deep-chainmap/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   flit-core,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -18,8 +19,7 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
-  # Tests are not published to pypi
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "deep_chainmap" ];
 
