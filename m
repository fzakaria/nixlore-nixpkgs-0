From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] python3Packages.anthropic: 0.62.0 -> 0.70.0
Date: Wed, 15 Oct 2025 18:28:31 +0000
Message-ID: <452333.patch.6204c706c0d2@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/6204c706c0d295974cf31dae6d33fa2cd071a1bc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anthropic/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 6259ce3314c2..763d4ff85785 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -10,12 +10,12 @@
 
   # dependencies
   anyio,
+  docstring-parser,
   distro,
   httpx,
   jiter,
   pydantic,
   sniffio,
-  tokenizers,
   typing-extensions,
 
   # optional dependencies
@@ -23,6 +23,7 @@
 
   # test
   dirty-equals,
+  inline-snapshot,
   nest-asyncio,
   pytest-asyncio,
   pytest-xdist,
@@ -32,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.62.0";
+  version = "0.70.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${version}";
-    hash = "sha256-EVLSC6ClHnmGqMoefMXj3M4dh812ZN5t9nF3gfCLyCo=";
+    hash = "sha256-eASFLiZHsOXh5lz3eZ6NNBrjZMIS7G0mgM5RPEx12Es=";
   };
 
   postPatch = ''
@@ -54,12 +55,12 @@ buildPythonPackage rec {
 
   dependencies = [
     anyio
+    docstring-parser
     distro
     httpx
     jiter
     pydantic
     sniffio
-    tokenizers
     typing-extensions
   ];
 
@@ -69,6 +70,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     dirty-equals
+    inline-snapshot
     nest-asyncio
     pytest-asyncio
     pytest-xdist
