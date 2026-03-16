From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.langchain-aws: 1.3.1 -> 1.4.0
Date: Mon, 16 Mar 2026 23:19:16 +0000
Message-ID: <500549.patch.69ce1dce7020@nixpkgs.nixlore.dev>
In-Reply-To: <500549@nixpkgs.nixlore.dev>
References: <500549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500549/commits/69ce1dce702059555e10ae47182f326fd38a0c7e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-aws/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index a1b15105683a..8234d482ebdf 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -8,13 +8,14 @@
 
   # dependencies
   boto3,
+  langchain,
   langchain-core,
   numpy,
   pydantic,
 
   # optional-dependencies
-  langchain-anthropic,
   anthropic,
+  langchain-anthropic,
 
   # tests
   langchain-tests,
@@ -28,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-aws";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-aws";
     tag = "langchain-aws==${finalAttrs.version}";
-    hash = "sha256-hKMTzN2NVMSMCVsFroFFUM0embz8KHbDnmunwOb9ofw=";
+    hash = "sha256-1zeZsLff0dcn9rJZu6zR6l/oXvXPXNTqKo0Ma+cXafo=";
   };
 
   postPatch = ''
@@ -49,6 +50,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     boto3
+    langchain
     langchain-core
     numpy
     pydantic
