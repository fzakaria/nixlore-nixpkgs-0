From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylatexenc: migrate to pyproject
Date: Sat, 29 Aug 2026 22:27:37 +0000
Message-ID: <557839.patch.b46750384d40@nixpkgs.nixlore.dev>
In-Reply-To: <557839@nixpkgs.nixlore.dev>
References: <557839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557839/commits/b46750384d407db89e09571fcca8015b7c62b18e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylatexenc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylatexenc/default.nix b/pkgs/development/python-modules/pylatexenc/default.nix
index 503ac226bf5b..0d61e86d11ec 100644
--- a/pkgs/development/python-modules/pylatexenc/default.nix
+++ b/pkgs/development/python-modules/pylatexenc/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pylatexenc";
   version = "2.11";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "phfaist";
@@ -17,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-Zv3Sjx0YpSCnoHHf3CSiGaFMS7FNgUUwvIxNX/k9tOg=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "pylatexenc" ];
   nativeCheckInputs = [ pytestCheckHook ];
 
