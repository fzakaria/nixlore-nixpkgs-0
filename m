From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.wsgitools: include missing module (fix build)
Date: Fri, 08 Aug 2025 13:35:01 +0000
Message-ID: <432011.patch.95dab8b63c23@nixpkgs.nixlore.dev>
In-Reply-To: <432011@nixpkgs.nixlore.dev>
References: <432011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432011/commits/95dab8b63c2393ddc10022573d55ae62be265024
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cgi and cgitb were removed with the 3.13 release of python. an (unsupported) replacement is available from pypi
---
 pkgs/development/python-modules/wsgitools/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wsgitools/default.nix b/pkgs/development/python-modules/wsgitools/default.nix
index 0cddfd943d17..4a968fec9838 100644
--- a/pkgs/development/python-modules/wsgitools/default.nix
+++ b/pkgs/development/python-modules/wsgitools/default.nix
@@ -6,6 +6,7 @@
   setuptools,
   pyasyncore,
   unittestCheckHook,
+  legacy-cgi,
 }:
 
 buildPythonPackage rec {
@@ -20,8 +21,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  # the built-in asyncore library was removed in python 3.13
-  dependencies = lib.optionals (pythonAtLeast "3.13") [ pyasyncore ];
+  # the built-in asyncore and cgi libraries were removed in python 3.13
+  dependencies = lib.optionals (pythonAtLeast "3.13") [
+    pyasyncore
+    legacy-cgi
+  ];
 
   pythonImportsCheck = [ "wsgitools" ];
 
