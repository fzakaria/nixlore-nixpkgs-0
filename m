From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] python3Packages.langchain-anthropic: 0.3.18 -> 1.0.0
Date: Thu, 23 Oct 2025 21:30:12 +0000
Message-ID: <455030.patch.18f5d7ef7f1d@nixpkgs.nixlore.dev>
In-Reply-To: <455030@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030/commits/18f5d7ef7f1dee6b34fe2dd89a3963750e4d491f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-anthropic/default.nix     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
index a0d9e62488cc..7c78e8547902 100644
--- a/pkgs/development/python-modules/langchain-anthropic/default.nix
+++ b/pkgs/development/python-modules/langchain-anthropic/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  pdm-backend,
+  hatchling,
 
   # dependencies
   anthropic,
@@ -12,6 +12,7 @@
   pydantic,
 
   # tests
+  langchain,
   langchain-tests,
   pytest-asyncio,
   pytestCheckHook,
@@ -22,19 +23,19 @@
 
 buildPythonPackage rec {
   pname = "langchain-anthropic";
-  version = "0.3.18";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-anthropic==${version}";
-    hash = "sha256-ZedCz4FyKowhxLVpHrBsmGKHkMCA5yW7ui6LI0QGQ44=";
+    hash = "sha256-3kW5w98t5F199k14MoCY2dZGrC/HdBzKuRpM37EY3LQ=";
   };
 
   sourceRoot = "${src.name}/libs/partners/anthropic";
 
-  build-system = [ pdm-backend ];
+  build-system = [ hatchling ];
 
   dependencies = [
     anthropic
@@ -49,6 +50,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    langchain
     langchain-tests
     pytest-asyncio
     pytestCheckHook
