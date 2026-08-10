From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ical: 14.0.1 -> 14.1.0
Date: Mon, 10 Aug 2026 20:42:26 +0000
Message-ID: <551261.patch.5bc29755c37e@nixpkgs.nixlore.dev>
In-Reply-To: <551261@nixpkgs.nixlore.dev>
References: <551261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551261/commits/5bc29755c37eaeb4a3a89c06117d2ec0900e1ebd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/ical/compare/14.0.1...14.1.0

Changelog: https://github.com/allenporter/ical/releases/tag/14.1.0
---
 pkgs/development/python-modules/ical/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 584a9235ae6f..1d53528df269 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   emoji,
   fetchFromGitHub,
@@ -7,6 +8,7 @@
   tzdata,
   pdoc,
   pydantic,
+  pytest-aiohttp,
   pytest-benchmark,
   pytestCheckHook,
   python-dateutil,
@@ -16,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ical";
-  version = "14.0.1";
+  version = "14.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "ical";
     tag = finalAttrs.version;
-    hash = "sha256-y+YKHSVPd1Lkkjty2xA1O4YKmXvE4c0yIASEhjV82xo=";
+    hash = "sha256-YbYZbgSEqfQP4VQ/g25o+NbCBLU0dxA0laoeP7c54Fw=";
   };
 
   build-system = [ setuptools ];
@@ -34,14 +36,20 @@ buildPythonPackage (finalAttrs: {
     pydantic
   ];
 
+  optional-dependencies = {
+    async = [ aiohttp ];
+  };
+
   nativeCheckInputs = [
     emoji
     freezegun
     pdoc
+    pytest-aiohttp
     pytest-benchmark
     pytestCheckHook
     syrupy
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pytestFlags = [ "--benchmark-disable" ];
 
