From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Sun, 18 Oct 2026 23:22:41 +0000
Message-ID: <575786.patch.d73ecc99b67e@nixpkgs.nixlore.dev>
In-Reply-To: <575786@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786/commits/d73ecc99b67e206ba4275ac89a4c3f51dfdf2e19
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anthropic/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index f46a68a7ba6c..a7e652a125a9 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -13,6 +13,7 @@
   docstring-parser,
   httpx2,
   jiter,
+  opentelemetry-api,
   pydantic,
   sniffio,
   typing-extensions,
@@ -29,6 +30,7 @@
   http-snapshot,
   inline-snapshot,
   nest-asyncio,
+  opentelemetry-sdk,
   pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
@@ -38,19 +40,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anthropic";
-  version = "1.8.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SWZ00mY28wgL4lgtfDVMmhZct5f8rbfU2NXepwwEadY=";
+    hash = "sha256-w/hQKC74BvWah8bDRgeNsmipk95p36K3J3fQPe/Jj4E=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail '"hatchling==1.26.3"' '"hatchling>=1.26.3"'
+      --replace-fail 'hatchling==' 'hatchling>='
   '';
 
   build-system = [
@@ -63,6 +65,7 @@ buildPythonPackage (finalAttrs: {
     docstring-parser
     httpx2
     jiter
+    opentelemetry-api
     pydantic
     sniffio
     typing-extensions
@@ -85,6 +88,7 @@ buildPythonPackage (finalAttrs: {
     http-snapshot
     inline-snapshot
     nest-asyncio
+    opentelemetry-sdk
     pytest-asyncio
     pytest-xdist
     pytestCheckHook
