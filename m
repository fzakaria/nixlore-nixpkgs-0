From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.markdown-inline-graphviz-extension: fix build
Date: Thu, 20 Aug 2026 13:00:50 +0000
Message-ID: <554694.patch.e9f97240ad51@nixpkgs.nixlore.dev>
In-Reply-To: <554694@nixpkgs.nixlore.dev>
References: <554694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554694/commits/e9f97240ad51633ebfa5428477bf3fc4917ead00
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../markdown-inline-graphviz-extension/default.nix     | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix b/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
index 24d525a38f18..4b27fd39df80 100644
--- a/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
+++ b/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pkgs, # Only for pkgs.graphviz
   lib,
   setuptools,
@@ -19,6 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-FUBRFImX5NOxyYAK7z5Bo8VKVQllTbEewEGZXtVMBQE=";
   };
 
+  patches = [
+    # Fix the version discrepancy between the package and the source code
+    # Should be removed at the next release
+    (fetchpatch {
+      url = "https://github.com/cesaremorel/markdown-inline-graphviz/commit/579f10af9fe7187c717c20615f65774f898c1a0d.patch";
+      hash = "sha256-PJdwQ6+vq28m55vbgFzlhMmgvFqGPsYfIaCYunG7bMU=";
+    })
+  ];
+
   # Using substituteInPlace because there's only one replacement
   postPatch = ''
     substituteInPlace markdown_inline_graphviz.py \
