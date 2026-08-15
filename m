From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.rebulk: 3.2.0 -> 6.0.1
Date: Sat, 15 Aug 2026 04:07:34 +0000
Message-ID: <552880.patch.91bc4f764033@nixpkgs.nixlore.dev>
In-Reply-To: <552880@nixpkgs.nixlore.dev>
References: <552880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552880/commits/91bc4f76403302fcb78beee101feb934704b7aa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Toilal/rebulk/blob/v6.0.1/CHANGELOG.md
---
 .../python-modules/rebulk/default.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/rebulk/default.nix b/pkgs/development/python-modules/rebulk/default.nix
index c937768c699b..2658c31c952d 100644
--- a/pkgs/development/python-modules/rebulk/default.nix
+++ b/pkgs/development/python-modules/rebulk/default.nix
@@ -4,20 +4,20 @@
   fetchPypi,
   pytestCheckHook,
   regex,
-  setuptools,
+  uv-build,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rebulk";
-  version = "3.2.0";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-DTC/gPygD6nGlxhaxHXarJveX2Rs4zOMn/XV3B69/rw=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-1t8MjIluFgCHxpgfN3DtUT7Jc6n0BmueSwYU6wi6DOE=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [ regex ];
 
@@ -28,8 +28,8 @@ buildPythonPackage rec {
   meta = {
     description = "Advanced string matching from simple patterns";
     homepage = "https://github.com/Toilal/rebulk/";
-    changelog = "https://github.com/Toilal/rebulk/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/Toilal/rebulk/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
