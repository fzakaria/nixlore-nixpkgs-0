From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pymupdf: disable tests that trigger Trace/BPT trap 5 on Darwin
Date: Mon, 01 Dec 2025 21:06:31 +0000
Message-ID: <466946.patch.939b29a06aca@nixpkgs.nixlore.dev>
In-Reply-To: <466946@nixpkgs.nixlore.dev>
References: <466946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466946/commits/939b29a06aca24252eec76bda4afa5a91abdad96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These attempt to access the UI from within the build and fail.

(cherry picked from commit edd2121adec96725952dca3fa47c354d6ff99ca0)
---
 pkgs/development/python-modules/pymupdf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 6f3e15e40b1a..92c88fdf783f 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -140,6 +140,11 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # mad about markdown table formatting
     "tests/test_tables.py::test_markdown"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin [
+    # Trace/BPT trap: 5 when getting widget options
+    "tests/test_4505.py"
+    "tests/test_widgets.py"
   ];
 
   pythonImportsCheck = [
