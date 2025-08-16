From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wsgitools: add missing legacy-cgi
Date: Sat, 16 Aug 2025 08:30:04 +0000
Message-ID: <434173.patch.94196c208e39@nixpkgs.nixlore.dev>
In-Reply-To: <434173@nixpkgs.nixlore.dev>
References: <434173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434173/commits/94196c208e3918507086707efed0dbaad6ed5ffd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wsgitools/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wsgitools/default.nix b/pkgs/development/python-modules/wsgitools/default.nix
index 83b33529214d..18e43357e5a6 100644
--- a/pkgs/development/python-modules/wsgitools/default.nix
+++ b/pkgs/development/python-modules/wsgitools/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchPypi,
-  setuptools,
+  legacy-cgi,
   pyasyncore,
+  pythonAtLeast,
+  setuptools,
   unittestCheckHook,
 }:
 
@@ -21,7 +22,9 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   # the built-in asyncore library was removed in python 3.12
-  dependencies = lib.optionals (pythonAtLeast "3.12") [ pyasyncore ];
+  dependencies =
+    lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ]
+    ++ lib.optionals (pythonAtLeast "3.12") [ pyasyncore ];
 
   pythonImportsCheck = [ "wsgitools" ];
 
