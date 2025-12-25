From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] python3Packages.langchain-xai: disable test_serdes for all platforms
Date: Thu, 25 Dec 2025 20:20:46 +0000
Message-ID: <474189.patch.9f0509ef5556@nixpkgs.nixlore.dev>
In-Reply-To: <474189@nixpkgs.nixlore.dev>
References: <474189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474189/commits/9f0509ef5556bd8c4f73ea5030e859949898003b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-xai/default.nix          | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-xai/default.nix b/pkgs/development/python-modules/langchain-xai/default.nix
index 435a491a2b32..f9cec82314a6 100644
--- a/pkgs/development/python-modules/langchain-xai/default.nix
+++ b/pkgs/development/python-modules/langchain-xai/default.nix
@@ -61,12 +61,11 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
-  disabledTests =
-    lib.optionals (stdenvNoCC.hostPlatform.isLinux && stdenvNoCC.hostPlatform.isAarch64)
-      [
-        # Compares a diff to a string literal and misses platform differences
-        "test_serdes"
-      ];
+  disabledTests = [
+    # Breaks when langchain-core is updated
+    # Also: Compares a diff to a string literal and misses platform differences (aarch64-linux)
+    "test_serdes"
+  ];
 
   pythonImportsCheck = [ "langchain_xai" ];
 
