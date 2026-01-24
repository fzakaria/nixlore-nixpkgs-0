From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.langchain-tests: review pyproject and update derivation
Date: Sat, 24 Jan 2026 20:15:35 +0000
Message-ID: <483453.patch.760296fce49b@nixpkgs.nixlore.dev>
In-Reply-To: <483453@nixpkgs.nixlore.dev>
References: <483453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483453/commits/760296fce49b4a22573edcfb407559deb5bc8e83
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-tests/default.nix               | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index 526ca96776a3..15356490fd7a 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -9,20 +9,18 @@
   # dependencies
   httpx,
   langchain-core,
-  syrupy,
-  pytest-benchmark,
-  pytest-codspeed,
+  numpy,
+  pytest-asyncio,
   pytest-recording,
+  pytest-socket,
+  syrupy,
   vcrpy,
 
   # buildInputs
-  pytest,
+  pytestCheckHook,
 
   # tests
-  numpy,
-  pytest-asyncio_0,
-  pytest-socket,
-  pytestCheckHook,
+  pytest-benchmark,
 
   # passthru
   gitUpdater,
@@ -44,35 +42,37 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  pythonRemoveDeps = [
+    "pytest-benchmark"
+    "pytest-codspeed"
+  ];
+
   pythonRelaxDeps = [
-    # Each component release requests the exact latest core.
-    # That prevents us from updating individual components.
-    "langchain-core"
-    "numpy"
     "syrupy"
   ];
 
   dependencies = [
     httpx
     langchain-core
-    pytest-asyncio_0
+    numpy
+    pytest-asyncio
     pytest-benchmark
-    pytest-codspeed
     pytest-recording
     pytest-socket
     syrupy
     vcrpy
   ];
 
-  buildInputs = [ pytest ];
-
   pythonImportsCheck = [ "langchain_tests" ];
 
   nativeBuildInputs = [
-    numpy
     pytestCheckHook
   ];
 
+  disabledTestMarks = [
+    "benchmark"
+  ];
+
   passthru = {
     # python updater script sets the wrong tag
     skipBulkUpdate = true;
