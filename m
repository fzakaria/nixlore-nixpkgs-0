From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pystemmer: fix build with structuredAttrs
Date: Sun, 14 Dec 2025 11:57:06 +0000
Message-ID: <470711.patch.8d8fb3ca580f@nixpkgs.nixlore.dev>
In-Reply-To: <470711@nixpkgs.nixlore.dev>
References: <470711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470711/commits/8d8fb3ca580f954094705ad0e61b3ba4c4b0b3c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystemmer/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pystemmer/default.nix b/pkgs/development/python-modules/pystemmer/default.nix
index 64a793ae4a12..39c0cfa07056 100644
--- a/pkgs/development/python-modules/pystemmer/default.nix
+++ b/pkgs/development/python-modules/pystemmer/default.nix
@@ -40,9 +40,10 @@ buildPythonPackage rec {
     export PYSTEMMER_SYSTEM_LIBSTEMMER="${lib.getDev libstemmer}/include"
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString [ "-I${lib.getDev libstemmer}/include" ];
-
-  NIX_CFLAGS_LINK = [ "-L${libstemmer}/lib" ];
+  env = {
+    NIX_CFLAGS_COMPILE = toString [ "-I${lib.getDev libstemmer}/include" ];
+    NIX_CFLAGS_LINK = toString [ "-L${libstemmer}/lib" ];
+  };
 
   pythonImportsCheck = [ "Stemmer" ];
 
@@ -52,6 +53,8 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Snowball stemming algorithms, for information retrieval";
     downloadPage = "https://github.com/snowballstem/pystemmer";
