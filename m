From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litestar: 2.13.0 -> 2.16.0
Date: Fri, 25 Jul 2025 11:20:17 +0000
Message-ID: <428287.patch.1305ab12b1bb@nixpkgs.nixlore.dev>
In-Reply-To: <428287@nixpkgs.nixlore.dev>
References: <428287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428287/commits/1305ab12b1bbc834d17f466e7d2859bf4e9b6384
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litestar/default.nix          | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
index abf46e6fce89..dcd051ce59d0 100644
--- a/pkgs/development/python-modules/litestar/default.nix
+++ b/pkgs/development/python-modules/litestar/default.nix
@@ -13,11 +13,13 @@
   cryptography,
   fsspec,
   httpx,
+  httpx-sse,
   jinja2,
   litestar-htmx,
   mako,
   msgspec,
   multidict,
+  multipart,
   picologging,
   polyfactory,
   psutil,
@@ -43,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "litestar";
-  version = "2.13.0";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "litestar";
     tag = "v${version}";
-    hash = "sha256-PR2DVNRtILHs7XwVi9/ZCVRJQFqfGLn1x2gpYtYjHDo=";
+    hash = "sha256-67O/NxPBBLa1QfH1o9laOAQEin8jRA8SkcV7QEzCjI0=";
   };
 
   build-system = [
@@ -64,11 +66,13 @@ buildPythonPackage rec {
     cryptography
     fsspec
     httpx
+    httpx-sse
     jinja2
     litestar-htmx
     mako
     msgspec
     multidict
+    multipart
     picologging
     polyfactory
     psutil
@@ -92,6 +96,12 @@ buildPythonPackage rec {
     pytest-rerunfailures
     versionCheckHook
   ];
+
+  disabledTests = [
+    # Network
+    "test_subprocess_async_client"
+  ];
+
   versionCheckProgramArg = "version";
 
   __darwinAllowLocalNetworking = true;
@@ -105,7 +115,7 @@ buildPythonPackage rec {
     homepage = "https://litestar.dev/";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    changelog = "https://github.com/litestar-org/litestar/releases/tag/v${version}";
+    changelog = "https://github.com/litestar-org/litestar/releases/tag/${src.tag}";
     description = "Production-ready, Light, Flexible and Extensible ASGI API framework";
     license = lib.licenses.mit;
     mainProgram = "litestar";
