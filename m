From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] hatch: 1.16.5 -> 1.18.2
Date: Sat, 21 Nov 2026 22:08:47 +0000
Message-ID: <591501.patch.7ab7e4268dc7@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/7ab7e4268dc76f7f78ddbd68b2d2130b71b2ed55
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/hatch/releases/tag/hatch-v1.18.2
---
 pkgs/development/python-modules/hatch/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hatch/default.nix b/pkgs/development/python-modules/hatch/default.nix
index c95b052cfcef..66961b81eb05 100644
--- a/pkgs/development/python-modules/hatch/default.nix
+++ b/pkgs/development/python-modules/hatch/default.nix
@@ -12,7 +12,8 @@
 
   # dependencies
   click,
-  httpx,
+  distro,
+  httpx2,
   hyperlink,
   keyring,
   packaging,
@@ -48,14 +49,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch";
-  version = "1.16.5";
+  version = "1.18.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "hatch";
     tag = "hatch-v${finalAttrs.version}";
-    hash = "sha256-pUlRy8ar0zXsGGSA1VTZyPiU4LruYp/maU2C5T4E5WI=";
+    hash = "sha256-J0brZmPL4rzX/OWYHaBVxKSZNNvz4ZRNl38y2dwFlqI=";
   };
 
   patches = [
@@ -77,8 +78,9 @@ buildPythonPackage (finalAttrs: {
   ];
   dependencies = [
     click
+    distro
     hatchling
-    httpx
+    httpx2
     hyperlink
     keyring
     packaging
@@ -106,6 +108,7 @@ buildPythonPackage (finalAttrs: {
     setuptools
     cargo
     gitMinimal
+    uv
     versionCheckHook
     writableTmpDirAsHomeHook
   ]
