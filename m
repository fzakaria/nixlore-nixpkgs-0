From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotankerkoenig: 0.5.3 -> 0.5.5
Date: Sun, 11 Oct 2026 11:10:53 +0000
Message-ID: <572773.patch.abebd0925df6@nixpkgs.nixlore.dev>
In-Reply-To: <572773@nixpkgs.nixlore.dev>
References: <572773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572773/commits/abebd0925df686879e669f10dcab5e6cb11aa203
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jpbede/aiotankerkoenig/releases/tag/v0.5.5
---
 pkgs/development/python-modules/aiotankerkoenig/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotankerkoenig/default.nix b/pkgs/development/python-modules/aiotankerkoenig/default.nix
index 63186466abeb..d88ce5eb7f4a 100644
--- a/pkgs/development/python-modules/aiotankerkoenig/default.nix
+++ b/pkgs/development/python-modules/aiotankerkoenig/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiohttp,
+  aiointercept,
   aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
@@ -16,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiotankerkoenig";
-  version = "0.5.3";
+  version = "0.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpbede";
     repo = "aiotankerkoenig";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0s0wapqMb0R/0aa7jlJLHgs7cXhLrqUjMiwZj2kUGEw=";
+    hash = "sha256-5lYWoqQo/Ur+dV/e8GU209hYVYnjeIFOM7APG0ScBwc=";
   };
 
   postPatch = ''
@@ -41,6 +42,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    aiointercept
     aioresponses
     pytest-asyncio
     pytest-cov-stub
