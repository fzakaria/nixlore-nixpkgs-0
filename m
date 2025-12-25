From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] python3Packages.langchain-fireworks: disable test_serdes
Date: Thu, 25 Dec 2025 20:20:44 +0000
Message-ID: <474189.patch.54290f74348a@nixpkgs.nixlore.dev>
In-Reply-To: <474189@nixpkgs.nixlore.dev>
References: <474189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474189/commits/54290f74348afd9039907796ae2a552620000de9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-fireworks/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 0b5317257556..44324e662aef 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -60,6 +60,11 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
+  disabledTests = [
+    # Fails when langchain-core gets ahead of this package
+    "test_serdes"
+  ];
+
   pythonImportsCheck = [ "langchain_fireworks" ];
 
   passthru = {
