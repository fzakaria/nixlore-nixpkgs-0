From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/43] python3Packages.unify: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:21 +0000
Message-ID: <481332.patch.e665f2e7bbaa@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/e665f2e7bbaa53b85169c4aa540cdaf2b3961b60
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unify/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unify/default.nix b/pkgs/development/python-modules/unify/default.nix
index daad747a52d9..556725bebd2b 100644
--- a/pkgs/development/python-modules/unify/default.nix
+++ b/pkgs/development/python-modules/unify/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonAtLeast,
-  pythonOlder,
   setuptools,
   pytestCheckHook,
   untokenize,
@@ -15,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   # lib2to3 usage and unmaintained since 2019
-  disabled = pythonOlder "3.9" || pythonAtLeast "3.13";
+  disabled = pythonAtLeast "3.13";
 
   src = fetchFromGitHub {
     owner = "myint";
