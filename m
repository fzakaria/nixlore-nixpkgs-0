From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.meeko: disable test failing with rdkit 2026.09
Date: Sat, 24 Oct 2026 10:51:37 +0000
Message-ID: <578277.patch.07821d7c1e5a@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/07821d7c1e5abb59045afad21ef02c1c55cba2aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/meeko/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/meeko/default.nix b/pkgs/development/python-modules/meeko/default.nix
index b153336a17ba..cb9caff9113e 100644
--- a/pkgs/development/python-modules/meeko/default.nix
+++ b/pkgs/development/python-modules/meeko/default.nix
@@ -77,6 +77,11 @@ buildPythonPackage rec {
     "test_altloc"
   ];
 
+  disabledTestPaths = [
+    # RuntimeError: Invariant Violation: bad direction in linearSearch (since rdkit 2026.09)
+    "test/cyclopentane_rigid_test.py::test"
+  ];
+
   pythonImportsCheck = [ "meeko" ];
 
   meta = {
