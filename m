From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiovitesy: 1.4.0 -> 1.4.6
Date: Fri, 30 Oct 2026 11:37:03 +0000
Message-ID: <580944.patch.cc9414b2b7e9@nixpkgs.nixlore.dev>
In-Reply-To: <580944@nixpkgs.nixlore.dev>
References: <580944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580944/commits/cc9414b2b7e95f8a6b74b5e9f9e84de9b5f4dc56
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/chemelli74/aiovitesy/blob/v1.4.6/CHANGELOG.md
---
 .../python-modules/aiovitesy/default.nix        | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovitesy/default.nix b/pkgs/development/python-modules/aiovitesy/default.nix
index c6f1412e82c5..696b913bff0f 100644
--- a/pkgs/development/python-modules/aiovitesy/default.nix
+++ b/pkgs/development/python-modules/aiovitesy/default.nix
@@ -3,6 +3,7 @@
   aiohttp,
   aiomqtt,
   buildPythonPackage,
+  certifi,
   fetchFromGitHub,
   openssl,
   orjson,
@@ -13,21 +14,33 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovitesy";
-  version = "1.4.0";
+  version = "1.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiovitesy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dbTgwtv+jxaYFgwEYUij0uANFyQ+J+G85b54ZPrSr9Y=";
+    hash = "sha256-3foOe9xv6quyGwWroeaebtHEDuGdS840U6VbJZku/+8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=84.2.1" "setuptools"
+  '';
+
+  pythonRelaxDeps = [
+    "aiohttp"
+    "certifi"
+    "orjson"
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
     aiomqtt
+    certifi
     orjson
   ];
 
