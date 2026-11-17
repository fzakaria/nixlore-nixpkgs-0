From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.cython-test-exception-raiser: 1.0.2 -> 26.4.1
Date: Tue, 17 Nov 2026 09:42:41 +0000
Message-ID: <589427.patch.907320ed802c@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/907320ed802cc8ef72bed6c12ec6b4047b8002ba
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/twisted/cython-test-exception-raiser/blob/26.4.1/CHANGELOG.rst
---
 .../cython-test-exception-raiser/default.nix     | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cython-test-exception-raiser/default.nix b/pkgs/development/python-modules/cython-test-exception-raiser/default.nix
index 9344f4da778e..5b2c39303bfd 100644
--- a/pkgs/development/python-modules/cython-test-exception-raiser/default.nix
+++ b/pkgs/development/python-modules/cython-test-exception-raiser/default.nix
@@ -2,25 +2,25 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  cython,
+  cython_3_2,
   setuptools,
   wheel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cython-test-exception-raiser";
-  version = "1.0.2";
+  version = "26.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twisted";
     repo = "cython-test-exception-raiser";
-    rev = "v${version}";
-    hash = "sha256-fwMq0pOrFUJnPndH/a6ghoo6mlcVSxtsWazqE9mCx3M=";
+    tag = finalAttrs.version;
+    hash = "sha256-TYgb8ZtEcXsVYgspK336H3WaZAYivTMcpvLAY/CEkkA=";
   };
 
   nativeBuildInputs = [
-    cython
+    cython_3_2
     setuptools
     wheel
   ];
@@ -30,11 +30,11 @@ buildPythonPackage rec {
   meta = {
     description = "Testing only. A cython simple extension which is used as helper for twisted/twisted Failure tests";
     homepage = "https://github.com/twisted/cython-test-exception-raiser";
-    changelog = "https://github.com/twisted/cython-test-exception-raiser/blob/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/twisted/cython-test-exception-raiser/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = with lib.licenses; [
       publicDomain
       mit
     ];
     maintainers = [ ];
   };
-}
+})
