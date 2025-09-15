From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.zconfig: 4.2 -> 4.3
Date: Mon, 15 Sep 2025 03:52:24 +0000
Message-ID: <443053.patch.acec5c8cf919@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/acec5c8cf91913449a339dcf427c27805d6703dc
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zopefoundation/ZConfig/blob/4.3/CHANGES.rst

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/zconfig/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zconfig/default.nix b/pkgs/development/python-modules/zconfig/default.nix
index 1ff7cd4d6608..bb739b974cca 100644
--- a/pkgs/development/python-modules/zconfig/default.nix
+++ b/pkgs/development/python-modules/zconfig/default.nix
@@ -13,20 +13,16 @@
 
 buildPythonPackage rec {
   pname = "zconfig";
-  version = "4.2";
+  version = "4.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-oOS1J3xM7oBgzjNaV4rEWPgsJArpaxZlkgDbxNmL/M4=";
+    hash = "sha256-RyIz5RX6Kb5shz54uKK0UMLNJdATPLRZYIN/M/GrT+M=";
   };
 
   patches = lib.optional stdenv.hostPlatform.isMusl ./remove-setlocale-test.patch;
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail 'setuptools <= 75.6.0' 'setuptools'
-  '';
-
   build-system = [ setuptools ];
 
   buildInputs = [
