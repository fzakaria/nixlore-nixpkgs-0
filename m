From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.webdav4: migrate to finalAttrs
Date: Thu, 19 Feb 2026 18:57:57 +0000
Message-ID: <492212.patch.9f8f12bb7c22@nixpkgs.nixlore.dev>
In-Reply-To: <492212@nixpkgs.nixlore.dev>
References: <492212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492212/commits/9f8f12bb7c22438b42085cc2720d3c0dbe2f473f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/webdav4/default.nix        | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/webdav4/default.nix b/pkgs/development/python-modules/webdav4/default.nix
index 5d9fac761aca..f2d462868c32 100644
--- a/pkgs/development/python-modules/webdav4/default.nix
+++ b/pkgs/development/python-modules/webdav4/default.nix
@@ -15,7 +15,7 @@
   wsgidav,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "webdav4";
   version = "0.11.0";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "skshetry";
     repo = "webdav4";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vWOxFoPxXFf5hmzbu9Ik3Mqg/70eFehqMF46gC6aDzQ=";
   };
 
@@ -37,16 +37,6 @@ buildPythonPackage rec {
     python-dateutil
   ];
 
-  nativeCheckInputs = [
-    cheroot
-    colorama
-    pytest-xdist
-    pytestCheckHook
-    pytest-cov-stub
-    wsgidav
-  ]
-  ++ optional-dependencies.fsspec;
-
   optional-dependencies = {
     fsspec = [ fsspec ];
     http2 = [ httpx.optional-dependencies.http2 ];
@@ -56,6 +46,16 @@ buildPythonPackage rec {
     ];
   };
 
+  nativeCheckInputs = [
+    cheroot
+    colorama
+    pytest-xdist
+    pytestCheckHook
+    pytest-cov-stub
+    wsgidav
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
   pythonImportsCheck = [ "webdav4" ];
 
   disabledTests = [
@@ -81,8 +81,8 @@ buildPythonPackage rec {
     description = "Library for interacting with WebDAV";
     mainProgram = "dav";
     homepage = "https://skshetry.github.io/webdav4/";
-    changelog = "https://github.com/skshetry/webdav4/releases/tag/v${version}";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/skshetry/webdav4/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
