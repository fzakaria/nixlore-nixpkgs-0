From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/53] python313Packages.securetar: 2025.2.1 -> 2026.2.0
Date: Wed, 04 Mar 2026 01:57:07 +0000
Message-ID: <496442.patch.f9a1423309d9@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/f9a1423309d921f61e873aa338b1f1ce70030951
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/securetar/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/securetar/default.nix b/pkgs/development/python-modules/securetar/default.nix
index 657b3855c416..5648a10ac554 100644
--- a/pkgs/development/python-modules/securetar/default.nix
+++ b/pkgs/development/python-modules/securetar/default.nix
@@ -3,25 +3,29 @@
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
+  pynacl,
   pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "securetar";
-  version = "2025.2.1";
+  version = "2026.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "securetar";
     tag = version;
-    hash = "sha256-uVzyVgS8bWxS7jhwVyv7wTNF8REW+dJIhkRaS/8/FmY=";
+    hash = "sha256-76JZN0Y9uW0+HUX+j1aCIz9qOjogZ0KXOXXK8rR8Z/4=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ cryptography ];
+  dependencies = [
+    cryptography
+    pynacl
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
