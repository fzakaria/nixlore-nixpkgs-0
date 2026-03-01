From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-socks: 2.8.0 -> 2.8.1
Date: Sun, 01 Mar 2026 13:57:13 +0000
Message-ID: <495522.patch.1dff92828679@nixpkgs.nixlore.dev>
In-Reply-To: <495522@nixpkgs.nixlore.dev>
References: <495522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495522/commits/1dff928286798fb214fc6bd8803c7c3da5c24862
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also enables tests, as `python3Packages.tiny-proxy` is in nixpkgs
---
 pkgs/development/python-modules/python-socks/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
index 8c77598f91cf..effeb9c0a994 100644
--- a/pkgs/development/python-modules/python-socks/default.nix
+++ b/pkgs/development/python-modules/python-socks/default.nix
@@ -10,6 +10,7 @@
   pytest-trio,
   pytestCheckHook,
   setuptools,
+  tiny-proxy,
   trio,
   trustme,
   yarl,
@@ -17,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "python-socks";
-  version = "2.8.0";
+  version = "2.8.1";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -26,7 +27,7 @@ buildPythonPackage rec {
     owner = "romis2012";
     repo = "python-socks";
     tag = "v${version}";
-    hash = "sha256-b19DfvoJo/9NCjgZ+07WdZGnXNS7/f+FgGdU8s1k2io=";
+    hash = "sha256-Eu4xeBZbZvAGfFArMiUlUQQa4yywKWj+azv+OHiKJfU=";
   };
 
   build-system = [ setuptools ];
@@ -43,14 +44,13 @@ buildPythonPackage rec {
     anyio = [ anyio ];
   };
 
-  doCheck = false; # requires tiny_proxy module
-
   nativeCheckInputs = [
     anyio
     flask
     pytest-asyncio
     pytest-trio
     pytestCheckHook
+    tiny-proxy
     trustme
     yarl
   ];
