From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] python3Packages.huggingface-hub: 1.30.0 -> 2.4.0
Date: Thu, 01 Oct 2026 08:54:43 +0000
Message-ID: <568954.patch.fb4ceeed258a@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/fb4ceeed258a19b863e2c2856326f808745e54b2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/huggingface_hub/compare/v1.30.0...v2.4.0

Changelog: https://github.com/huggingface/huggingface_hub/releases/tag/v2.4.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/huggingface-hub/default.nix       | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 19dd1326a591..04ba3d3f5b39 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -11,7 +11,7 @@
   filelock,
   fsspec,
   hf-xet,
-  httpx,
+  httpx2,
   packaging,
   pyyaml,
   tqdm,
@@ -42,7 +42,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huggingface-hub";
-  version = "1.30.0";
+  version = "2.4.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -50,20 +50,17 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "huggingface_hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-43yZ9wOmCaGw8wcuD0j91kKYwzgf9xqSTabYJaA+tDg=";
+    hash = "sha256-EbKvIHuUUUcA24dfB4pFJlrAo6Q4WCIPbJps/KUZxXY=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "click"
-  ];
   dependencies = [
     click
     filelock
     fsspec
     hf-xet
-    httpx
+    httpx2
     packaging
     pyyaml
     tqdm
@@ -91,7 +88,6 @@ buildPythonPackage (finalAttrs: {
     oauth = [
       authlib
       fastapi
-      httpx
       itsdangerous
     ];
     torch = [
