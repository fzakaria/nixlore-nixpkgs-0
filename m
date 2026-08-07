From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyjnius: migrate to pyproject
Date: Fri, 07 Aug 2026 22:57:51 +0000
Message-ID: <550333.patch.db017de49045@nixpkgs.nixlore.dev>
In-Reply-To: <550333@nixpkgs.nixlore.dev>
References: <550333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550333/commits/db017de490452a14897082a39fedb114b41ff053
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjnius/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyjnius/default.nix b/pkgs/development/python-modules/pyjnius/default.nix
index ca024f6f5f13..b2aab1bf5c5f 100644
--- a/pkgs/development/python-modules/pyjnius/default.nix
+++ b/pkgs/development/python-modules/pyjnius/default.nix
@@ -4,18 +4,27 @@
   cython,
   fetchPypi,
   jdk,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyjnius";
   version = "1.7.0";
-  format = "setuptools";
+
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-n4FwhISwqE6tPrC6hOU6xXnkxDyhDHRvmJip891Q9U0=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "Cython~=3.1.2" "Cython"
+  '';
+
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
     jdk
     cython
