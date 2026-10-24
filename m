From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-lazy-fixture: add pytest to dependencies
Date: Sat, 24 Oct 2026 21:56:26 +0000
Message-ID: <578528.patch.65d8d312a23f@nixpkgs.nixlore.dev>
In-Reply-To: <578528@nixpkgs.nixlore.dev>
References: <578528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578528/commits/65d8d312a23f88a0642be68062f3395378ce90bb
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's setup.py declares install_requires = ['pytest>=3.2.5'], but
pytest only reached the package through pytestCheckHook. With doCheck
disabled, pythonImportsCheck fails on `import pytest`.

Assisted-by: Claude Code (claude-opus-5)
---
 .../development/python-modules/pytest-lazy-fixture/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-lazy-fixture/default.nix b/pkgs/development/python-modules/pytest-lazy-fixture/default.nix
index 8f66af9543c2..3311ec16ad4c 100644
--- a/pkgs/development/python-modules/pytest-lazy-fixture/default.nix
+++ b/pkgs/development/python-modules/pytest-lazy-fixture/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytest,
   pytestCheckHook,
 }:
 
@@ -24,6 +25,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  dependencies = [ pytest ];
+
   pythonImportsCheck = [ "pytest_lazyfixture" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
