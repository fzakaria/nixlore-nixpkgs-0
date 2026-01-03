From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.langchain-experimental: disable failing tests due to ast changes in 3.14
Date: Sat, 03 Jan 2026 04:56:37 +0000
Message-ID: <476504.patch.4d94f5f28ad4@nixpkgs.nixlore.dev>
In-Reply-To: <476504@nixpkgs.nixlore.dev>
References: <476504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476504/commits/4d94f5f28ad4b67b6b09839275b49ce2442dc4cc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-experimental/default.nix     | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-experimental/default.nix b/pkgs/development/python-modules/langchain-experimental/default.nix
index 65223f9cfc72..84b8e7a40d92 100644
--- a/pkgs/development/python-modules/langchain-experimental/default.nix
+++ b/pkgs/development/python-modules/langchain-experimental/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   pdm-backend,
@@ -62,6 +63,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "langchain_experimental" ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # AttributeError: module 'ast' has no attribute 'Str'
+    # https://github.com/langchain-ai/langchain-community/issues/492
+    "test_color_question_1"
+    "test_color_question_2"
+  ];
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "libs/experimental/v";
   };
