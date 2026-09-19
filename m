From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.llmx: add httpx2, modernize
Date: Sat, 19 Sep 2026 17:56:41 +0000
Message-ID: <565000.patch.f45368cff70d@nixpkgs.nixlore.dev>
In-Reply-To: <565000@nixpkgs.nixlore.dev>
References: <565000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565000/commits/f45368cff70dd9666adb10cb2068a25a93ced089
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llmx/default.nix           | 35 +++++++++++--------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/llmx/default.nix b/pkgs/development/python-modules/llmx/default.nix
index 3a918568c958..2c2f836f7a9b 100644
--- a/pkgs/development/python-modules/llmx/default.nix
+++ b/pkgs/development/python-modules/llmx/default.nix
@@ -2,29 +2,33 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+
   setuptools-scm,
   setuptools,
-  pydantic,
-  openai,
-  tiktoken,
-  diskcache,
+
+  accelerate,
   cohere,
+  diskcache,
+  fastapi,
   google-auth,
-  typer,
+  httpx2,
+  openai,
+  pydantic,
   pyyaml,
+  tiktoken,
   transformers,
-  fastapi,
+  typer,
   uvicorn,
-  accelerate,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "llmx";
   version = "0.0.21a0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-OEo6wIaDTktzAsP0rOmhxjFSHygTR/EpcRI6AXsu+6M=";
   };
 
@@ -34,14 +38,15 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    pydantic
-    openai
-    tiktoken
-    diskcache
     cohere
+    diskcache
     google-auth
-    typer
+    httpx2
+    openai
+    pydantic
     pyyaml
+    tiktoken
+    typer
   ];
 
   optional-dependencies = {
@@ -68,4 +73,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
   };
-}
+})
