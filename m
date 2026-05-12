From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asf-search: skip tests with missing helper and network access
Date: Tue, 12 May 2026 06:24:15 +0000
Message-ID: <519272.patch.19fea737b814@nixpkgs.nixlore.dev>
In-Reply-To: <519272@nixpkgs.nixlore.dev>
References: <519272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519272/commits/19fea737b814cc27c6a2665d54c680317cf2f9bc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asf-search/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
index 402bb9d11360..734cf435cf11 100644
--- a/pkgs/development/python-modules/asf-search/default.nix
+++ b/pkgs/development/python-modules/asf-search/default.nix
@@ -51,6 +51,13 @@ buildPythonPackage rec {
     tenacity
   ];
 
+  disabledTestPaths = [
+    # requires asf_enumeration, not packaged
+    "tests/BaselineSearch/test_baseline_search.py"
+    # requires network
+    "tests/Pair/test_Pair.py"
+  ];
+
   pythonImportsCheck = [ "asf_search" ];
 
   meta = {
