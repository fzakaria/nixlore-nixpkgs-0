From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiohttp-sse: use finalAttrs
Date: Wed, 28 Oct 2026 04:49:41 +0000
Message-ID: <579924.patch.ff2a049683a6@nixpkgs.nixlore.dev>
In-Reply-To: <579924@nixpkgs.nixlore.dev>
References: <579924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579924/commits/ff2a049683a6c7b185b90ba3fd318c67fbecf00f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-sse/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-sse/default.nix b/pkgs/development/python-modules/aiohttp-sse/default.nix
index fa397f2ac443..03f45343aa2a 100644
--- a/pkgs/development/python-modules/aiohttp-sse/default.nix
+++ b/pkgs/development/python-modules/aiohttp-sse/default.nix
@@ -9,7 +9,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiohttp-sse";
   version = "3.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp-sse";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5Q5k2R0kE1U8IvT9sidezpUYKSjRwSzzMJA4EDMIWfo=";
   };
 
@@ -38,10 +38,10 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   meta = {
-    changelog = "https://github.com/aio-libs/aiohttp-sse/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/aio-libs/aiohttp-sse/blob/${finalAttrs.src.tag}/CHANGES.rst";
     description = "Server-sent events support for aiohttp";
     homepage = "https://github.com/aio-libs/aiohttp-sse";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
