From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-xai: disable failing test on aarch64-linux
Date: Thu, 17 Jul 2025 16:31:51 +0000
Message-ID: <426142.patch.4c4de8ca210b@nixpkgs.nixlore.dev>
In-Reply-To: <426142@nixpkgs.nixlore.dev>
References: <426142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426142/commits/4c4de8ca210bca572dfd79335baf4fd6b262e9b7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_serdes compares a diff to a magic string
---
 pkgs/development/python-modules/langchain-xai/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-xai/default.nix b/pkgs/development/python-modules/langchain-xai/default.nix
index f1126507fe82..62b7b4595438 100644
--- a/pkgs/development/python-modules/langchain-xai/default.nix
+++ b/pkgs/development/python-modules/langchain-xai/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenvNoCC,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -60,6 +61,13 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests/unit_tests" ];
 
+  disabledTests =
+    lib.optionals (stdenvNoCC.hostPlatform.isLinux && stdenvNoCC.hostPlatform.isAarch64)
+      [
+        # Compares a diff to a string literal and misses platform differences
+        "test_serdes"
+      ];
+
   pythonImportsCheck = [ "langchain_xai" ];
 
   passthru.updateScript = gitUpdater {
