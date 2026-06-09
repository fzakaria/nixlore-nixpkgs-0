From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.langchain-ollama: update check inputs
Date: Tue, 09 Jun 2026 22:04:14 +0000
Message-ID: <530111.patch.6702699abd89@nixpkgs.nixlore.dev>
In-Reply-To: <530111@nixpkgs.nixlore.dev>
References: <530111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530111/commits/6702699abd89d1ba5139dd9c0af44cb0607f1eb1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-ollama/default.nix           | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-ollama/default.nix b/pkgs/development/python-modules/langchain-ollama/default.nix
index 1614d8f7bd8c..7e2601530d6b 100644
--- a/pkgs/development/python-modules/langchain-ollama/default.nix
+++ b/pkgs/development/python-modules/langchain-ollama/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  stdenv,
 
   # build-system
   hatchling,
@@ -14,6 +15,7 @@
   langchain-tests,
   pytestCheckHook,
   pytest-asyncio,
+  pytest-socket,
   syrupy,
 
   # passthru
@@ -53,11 +55,17 @@ buildPythonPackage rec {
     langchain-tests
     pytestCheckHook
     pytest-asyncio
+    pytest-socket
     syrupy
   ];
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Darwin prevents the expected shell from spawning to run this
+    "test_standard_params_model_override"
+  ];
+
   pythonImportsCheck = [ "langchain_ollama" ];
 
   passthru = {
