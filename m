From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fontmake: clean up depencies
Date: Wed, 09 Sep 2026 09:48:57 +0000
Message-ID: <561546.patch.8859f5089e69@nixpkgs.nixlore.dev>
In-Reply-To: <561546@nixpkgs.nixlore.dev>
References: <561546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561546/commits/8859f5089e69c6857d3e169a667ce6ac81b53fa4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fontmake/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fontmake/default.nix b/pkgs/development/python-modules/fontmake/default.nix
index 935ce1a31aa4..d65e80afab85 100644
--- a/pkgs/development/python-modules/fontmake/default.nix
+++ b/pkgs/development/python-modules/fontmake/default.nix
@@ -2,8 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   pytestCheckHook,
+  cattrs,
   fontmath,
   fonttools,
   glyphslib,
@@ -46,12 +46,18 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     pathops = [ skia-pathops ];
+    lxml = [ ];
+    mutatormath = [ ];
     autohint = [ ttfautohint-py ];
     json = ufolib2.optional-dependencies.json;
     repacker = fonttools.optional-dependencies.repacker;
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ finalAttrs.passthru.optional-dependencies.autohint;
+  nativeCheckInputs = [
+    pytestCheckHook
+    cattrs
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.autohint;
 
   pythonImportsCheck = [ "fontmake" ];
 
