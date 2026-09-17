From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/40] python3Packages.llmx: fix dependencies, switch to finalAttrs
Date: Thu, 17 Sep 2026 21:42:09 +0000
Message-ID: <564353.patch.8b1148c76c81@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/8b1148c76c81081a4380927272475cbe1709ee35
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llmx/default.nix           | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/llmx/default.nix b/pkgs/development/python-modules/llmx/default.nix
index 3a918568c958..fb3a93ca1674 100644
--- a/pkgs/development/python-modules/llmx/default.nix
+++ b/pkgs/development/python-modules/llmx/default.nix
@@ -2,29 +2,34 @@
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
+  anthropic,
+  bitsandbytes,
   cohere,
+  diskcache,
+  fastapi,
   google-auth,
-  typer,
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
 
@@ -34,14 +39,15 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    pydantic
-    openai
-    tiktoken
-    diskcache
+    anthropic
     cohere
+    diskcache
     google-auth
-    typer
+    openai
+    pydantic
     pyyaml
+    tiktoken
+    typer
   ];
 
   optional-dependencies = {
@@ -51,6 +57,7 @@ buildPythonPackage rec {
     ];
     transformers = [
       accelerate
+      bitsandbytes
       transformers
     ]
     ++ transformers.optional-dependencies.torch;
@@ -68,4 +75,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
   };
-}
+})
