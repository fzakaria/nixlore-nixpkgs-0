From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ddgs: 9.16.0 -> 9.16.1
Date: Fri, 30 Oct 2026 23:56:19 +0000
Message-ID: <581194.patch.249c8d390bf5@nixpkgs.nixlore.dev>
In-Reply-To: <581194@nixpkgs.nixlore.dev>
References: <581194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581194/commits/249c8d390bf530e2f724952365154802242d7ec9
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ddgs/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
index 7c4bf2c96042..a7870c49e788 100644
--- a/pkgs/development/python-modules/ddgs/default.nix
+++ b/pkgs/development/python-modules/ddgs/default.nix
@@ -11,18 +11,19 @@
   trio,
   uvicorn,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ddgs";
-  version = "9.16.0";
+  version = "9.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "ddgs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r65Ak4J6W47sQrDfo1KVcBjgavXjvcprggrA0BoEMA0=";
+    hash = "sha256-R2kk6tGzHJjxeh/6TfeID11ChwABQo+Kjhv/itKsfD4=";
   };
 
   build-system = [ setuptools ];
@@ -48,7 +49,10 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
   versionCheckProgramArg = "version";
 
   pythonImportsCheck = [ "ddgs" ];
