From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.lyngdorf: 1.10.0 -> 2.2.1
Date: Wed, 07 Oct 2026 16:29:34 +0000
Message-ID: <571402.patch.6523ad38c4c3@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/6523ad38c4c37606cb23a29a3961feec325be7c1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fishloa/lyngdorf/releases/tag/v2.2.1
---
 pkgs/development/python-modules/lyngdorf/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lyngdorf/default.nix b/pkgs/development/python-modules/lyngdorf/default.nix
index df4610c850f5..357e81982d59 100644
--- a/pkgs/development/python-modules/lyngdorf/default.nix
+++ b/pkgs/development/python-modules/lyngdorf/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiohttp,
   attrs,
   buildPythonPackage,
   fetchFromGitHub,
@@ -10,19 +11,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lyngdorf";
-  version = "1.10.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fishloa";
     repo = "lyngdorf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CXKDXaCwn9n3VprpS5JuKXI/zOEPPgv94cyhEtDEknw=";
+    hash = "sha256-bCQKKr8woaFM06DYbGz5RmRtZzwQk1MAmYrSIZTzAn8=";
   };
 
   build-system = [ poetry-core ];
 
-  dependencies = [ attrs ];
+  dependencies = [
+    aiohttp
+    attrs
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
