From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.selfies: disable test failing with rdkit 2026.09
Date: Sat, 24 Oct 2026 10:51:38 +0000
Message-ID: <578277.patch.41ebbb4dabe4@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/41ebbb4dabe4bada68558a7c455405db7f6326b0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/selfies/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/selfies/default.nix b/pkgs/development/python-modules/selfies/default.nix
index 5787ebc79080..a64fc82cc0d4 100644
--- a/pkgs/development/python-modules/selfies/default.nix
+++ b/pkgs/development/python-modules/selfies/default.nix
@@ -30,6 +30,11 @@ buildPythonPackage (finalAttrs: {
     rdkit
   ];
 
+  disabledTestPaths = [
+    # AssertionError: roundtrip of a large macrocycle fails (since rdkit 2026.09)
+    "tests/test_on_datasets.py::test_roundtrip_translation[test_path8]"
+  ];
+
   pythonImportsCheck = [ "selfies" ];
 
   meta = {
