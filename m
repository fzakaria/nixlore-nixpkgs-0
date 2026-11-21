From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.xdis: 6.3.0 -> 6.3.1
Date: Sat, 21 Nov 2026 22:09:24 +0000
Message-ID: <591501.patch.1369f32837d3@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/1369f32837d3a772dcd076a349a9d5f4f84f40ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rocky/python-xdis/releases/tag/6.3.1
---
 .../python-modules/xdis/default.nix           | 20 ++-----------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index 39a50ce8511a..e93793e6aec6 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
-  fetchpatch,
   pytestCheckHook,
   setuptools,
   six,
@@ -11,31 +10,16 @@
 
 buildPythonPackage rec {
   pname = "xdis";
-  version = "6.3.0";
+  version = "6.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rocky";
     repo = "python-xdis";
     tag = version;
-    hash = "sha256-k1SawlgbItbWe8J2pAxYOku/4CHyzWH3UR1j3kBZy1Q=";
+    hash = "sha256-onTEIyH4Cgu/pAYoN4owyOhlF5jTHZ8Wls/FKiE0I3Y=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "python-3.13.13.patch";
-      url = "https://github.com/rocky/python-xdis/commit/f2c46c8c89898157c2345c0a026a2d31f14e7ea9.patch";
-      includes = [ "xdis/magics.py" ];
-      hash = "sha256-+k3mbiAmM69Pl7k0Wogx+qpib5+p3Gn/pSpnDn5e6pE=";
-    })
-    (fetchpatch {
-      name = "python-3.14.4.patch";
-      url = "https://github.com/rocky/python-xdis/commit/36a1a2442c224e3bfca776f727a5e262968855a4.patch";
-      includes = [ "xdis/magics.py" ];
-      hash = "sha256-q+MX737Xn+iUObuV5IirnT71/0W6JH0TgtmS1cqR0x4=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
