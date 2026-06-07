From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cccolutils: migrate to pyproject
Date: Sun, 07 Jun 2026 02:20:52 +0000
Message-ID: <529001.patch.6b3a5bf71e15@nixpkgs.nixlore.dev>
In-Reply-To: <529001@nixpkgs.nixlore.dev>
References: <529001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529001/commits/6b3a5bf71e15dc272661fdf90dc7e62423b34d8f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cccolutils/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cccolutils/default.nix b/pkgs/development/python-modules/cccolutils/default.nix
index ee5895c411dc..6ad65300fbfa 100644
--- a/pkgs/development/python-modules/cccolutils/default.nix
+++ b/pkgs/development/python-modules/cccolutils/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   git,
   gitpython,
   krb5-c, # C krb5 library, not PyPI krb5
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "cccolutils";
   version = "1.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "CCColUtils";
@@ -20,9 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-YzKjG43biRbTZKtzSUHHhtzOfcZfzISHDFolqzrBjL8=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ krb5-c ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     git
     gitpython
     mock
