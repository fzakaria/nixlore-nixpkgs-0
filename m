From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.langsmith: 0.6.4 -> 0.7.12
Date: Thu, 05 Mar 2026 04:26:31 +0000
Message-ID: <496778.patch.7297398c31a9@nixpkgs.nixlore.dev>
In-Reply-To: <496778@nixpkgs.nixlore.dev>
References: <496778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496778/commits/7297398c31a964330d731279334769f342f4d7b0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langsmith/default.nix            | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index c6d4eb68507d..8646c2282a6b 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -14,6 +13,7 @@
   requests,
   requests-toolbelt,
   uuid-utils,
+  xxhash,
   zstandard,
 
   # tests
@@ -23,6 +23,7 @@
   multipart,
   opentelemetry-sdk,
   pytest-asyncio,
+  pytest-httpx,
   pytest-socket,
   pytest-vcr,
   pytestCheckHook,
@@ -30,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "langsmith";
-  version = "0.6.4";
+  version = "0.7.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-sdk";
     tag = "v${version}";
-    hash = "sha256-325A2kEx2UrykxVRzp6WQCPrg92Vy+6R1CfgnCLV2V8=";
+    hash = "sha256-5BVQYlp/RMFN1Ja75gz9iFneqkSuoDpqXilHbyEAPdA=";
   };
 
   sourceRoot = "${src.name}/python";
@@ -53,6 +54,7 @@ buildPythonPackage rec {
     requests
     requests-toolbelt
     uuid-utils
+    xxhash
     zstandard
   ];
 
@@ -60,9 +62,10 @@ buildPythonPackage rec {
     anthropic
     attrs
     dataclasses-json
+    multipart
     opentelemetry-sdk
     pytest-asyncio
-    multipart
+    pytest-httpx
     pytest-socket
     pytest-vcr
     pytestCheckHook
@@ -93,6 +96,8 @@ buildPythonPackage rec {
     # flaky time comparisons
     # https://github.com/langchain-ai/langsmith-sdk/issues/2245
     "tests/unit_tests/test_uuid_v7.py"
+    # google-adk isn't packaged (and has an enormous number of dependencies)
+    "tests/unit_tests/wrappers/test_google_adk.py"
   ];
 
   pythonImportsCheck = [ "langsmith" ];
