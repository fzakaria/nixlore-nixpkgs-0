From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.docling-serve: 0.11.0 -> 0.14.0
Date: Wed, 16 Jul 2025 09:35:34 +0000
Message-ID: <425736.patch.42e21ee3fef1@nixpkgs.nixlore.dev>
In-Reply-To: <425736@nixpkgs.nixlore.dev>
References: <425736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425736/commits/42e21ee3fef148e0fc4fd48b0d754caabe8a2578
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-serve/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index d0c27dd14a5a..07c5e977dcf3 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -13,6 +13,7 @@
   uvicorn,
   websockets,
   tesserocr,
+  typer,
   rapidocr-onnxruntime,
   onnxruntime,
   torch,
@@ -28,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "docling-serve";
-  version = "0.11.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-serve";
     tag = "v${version}";
-    hash = "sha256-dPCD7Ovc6Xiga+gYOwg0mJIIhHywVOyxKIAFF5XUsYw=";
+    hash = "sha256-R8W/FXKj2wLJOcjwIsna/2wFOLGM80Qr3WlYPJTTSNU=";
   };
 
   postPatch = ''
@@ -53,7 +54,7 @@ buildPythonPackage rec {
   ];
 
   pythonRemoveDeps = [
-    "mlx-vlm" # not yet avainable on nixpkgs
+    "mlx-vlm" # not yet available on nixpkgs
   ];
 
   dependencies =
@@ -63,6 +64,7 @@ buildPythonPackage rec {
       httpx
       pydantic-settings
       python-multipart
+      typer
       uvicorn
       websockets
     ]
