From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whodap: 0.1.16 -> 0.2.1
Date: Fri, 23 Oct 2026 21:00:12 +0000
Message-ID: <578052.patch.efa2ba2ed6d7@nixpkgs.nixlore.dev>
In-Reply-To: <578052@nixpkgs.nixlore.dev>
References: <578052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578052/commits/efa2ba2ed6d72befdd03b2b9ea65ccb9c2ff93d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pogzyb/whodap/releases/tag/v0.2.1
---
 pkgs/development/python-modules/whodap/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/whodap/default.nix b/pkgs/development/python-modules/whodap/default.nix
index 33bdf8b427ae..a4cc6b64a799 100644
--- a/pkgs/development/python-modules/whodap/default.nix
+++ b/pkgs/development/python-modules/whodap/default.nix
@@ -5,19 +5,20 @@
   pytest-asyncio,
   pytestCheckHook,
   httpx,
+  httpx2,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "whodap";
-  version = "0.1.16";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pogzyb";
     repo = "whodap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ybJiAWrAcs/9/8WutqsHvwsiWxR+tJL9wcQRaOiUZNQ=";
+    hash = "sha256-p9a8UJnq1ZqsHRUb46nTq+QLJy8+gOWdM496rZzdn9s=";
   };
 
   postPatch = ''
@@ -28,7 +29,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  dependencies = [ httpx ];
+  dependencies = [
+    httpx
+    httpx2
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
