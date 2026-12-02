From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.angr: fix build with pycparser 3.12
Date: Wed, 02 Dec 2026 09:57:52 +0000
Message-ID: <596528.patch.35d64ae0c440@nixpkgs.nixlore.dev>
In-Reply-To: <596528@nixpkgs.nixlore.dev>
References: <596528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596528/commits/35d64ae0c4405b421929684c20bd6d575acf0020
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/angr/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index c953d425b452..2f1418a4e1a5 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -12,6 +12,7 @@
   cxxheaderparser,
   fastmcp,
   fetchFromGitHub,
+  fetchpatch,
   gitpython,
   grpcio-tools,
   keystone-engine,
@@ -65,10 +66,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-EC14fYJHvRizizv2dPaiCJNUo90ief9ohqozoZweaaw=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "pycparser-3.12-compat.patch";
+      url = "https://github.com/angr/angr/commit/9411b1b87d077d6ab954b0f7e433dc8f466a4857.patch";
+      hash = "sha256-6rzyAs4hlSNY8pSb2Sv9OJbXozxF1+W82cFH1Lr7CLQ=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "cxxheaderparser"
     "lmdb"
-    "pycparser"
     "pypcode"
     "z3-solver"
   ];
