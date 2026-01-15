From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blosc2: disable tests that generate > 5K threads
Date: Thu, 15 Jan 2026 00:03:27 +0000
Message-ID: <480209.patch.01c5794095e6@nixpkgs.nixlore.dev>
In-Reply-To: <480209@nixpkgs.nixlore.dev>
References: <480209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480209/commits/01c5794095e618fd92f914b36192c76e00411c3a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blosc2/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index 8e835b2e1a37..b0c754f05411 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -76,6 +76,10 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals runTorchTests [ torch ];
 
+  disabledTestMarks = [
+    "network"
+  ];
+
   disabledTests = [
     # attempts external network requests
     "test_with_remote"
@@ -85,6 +89,14 @@ buildPythonPackage rec {
     "test_expand_dims"
   ];
 
+  disabledTestPaths = [
+    # Threads grow without limit
+    # https://github.com/Blosc/python-blosc2/issues/556
+    "tests/ndarray/test_lazyexpr.py"
+    "tests/ndarray/test_lazyexpr_fields.py"
+    "tests/ndarray/test_reductions.py"
+  ];
+
   passthru.c-blosc2 = c-blosc2;
 
   meta = {
