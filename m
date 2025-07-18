From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.docling-serve: 0.14.0 -> 1.0.0
Date: Fri, 18 Jul 2025 14:46:05 +0000
Message-ID: <426406.patch.7189c1969bae@nixpkgs.nixlore.dev>
In-Reply-To: <426406@nixpkgs.nixlore.dev>
References: <426406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426406/commits/7189c1969baec665146299def1fccdd61ccaf19b
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-serve/default.nix        | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index 07c5e977dcf3..a5923a766140 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -6,10 +6,12 @@
   setuptools-scm,
   # python dependencies
   docling,
+  docling-jobkit,
   fastapi,
   httpx,
   pydantic-settings,
   python-multipart,
+  scalar-fastapi,
   uvicorn,
   websockets,
   tesserocr,
@@ -29,21 +31,16 @@
 
 buildPythonPackage rec {
   pname = "docling-serve";
-  version = "0.14.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-serve";
     tag = "v${version}";
-    hash = "sha256-R8W/FXKj2wLJOcjwIsna/2wFOLGM80Qr3WlYPJTTSNU=";
+    hash = "sha256-kvtsutdQXk9mxx90fHXlzxFXrA7v+TdlgjrKCSFuuVU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"kfp[kubernetes]>=2.10.0",' ""
-  '';
-
   build-system = [
     hatchling
     setuptools-scm
@@ -60,10 +57,12 @@ buildPythonPackage rec {
   dependencies =
     [
       docling
+      (docling-jobkit.override { inherit withTesserocr withRapidocr; })
       fastapi
       httpx
       pydantic-settings
       python-multipart
+      scalar-fastapi
       typer
       uvicorn
       websockets
