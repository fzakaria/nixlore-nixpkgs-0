From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.x-transformers: disable failing test on python 3.14
Date: Sun, 25 Jan 2026 23:31:26 +0000
Message-ID: <483804.patch.e7e21246b31d@nixpkgs.nixlore.dev>
In-Reply-To: <483804@nixpkgs.nixlore.dev>
References: <483804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483804/commits/e7e21246b31d493c1a571efe4139e908ea932b13
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/x-transformers/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/x-transformers/default.nix b/pkgs/development/python-modules/x-transformers/default.nix
index 9d9baffdef6f..48b3e453210a 100644
--- a/pkgs/development/python-modules/x-transformers/default.nix
+++ b/pkgs/development/python-modules/x-transformers/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   hatchling,
@@ -41,6 +42,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # RuntimeError: torch.compile is not supported on Python 3.14+
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [ "test_up" ];
+
   pythonImportsCheck = [ "x_transformers" ];
 
   meta = {
