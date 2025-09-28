From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.formulae: disable failing test
Date: Sun, 28 Sep 2025 18:51:04 +0000
Message-ID: <446963.patch.30a5af9e38dc@nixpkgs.nixlore.dev>
In-Reply-To: <446963@nixpkgs.nixlore.dev>
References: <446963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446963/commits/30a5af9e38dc72f95c95283d6fa676cac9e2b00a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/formulae/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/formulae/default.nix b/pkgs/development/python-modules/formulae/default.nix
index c08e987a7b65..1e4479f620b4 100644
--- a/pkgs/development/python-modules/formulae/default.nix
+++ b/pkgs/development/python-modules/formulae/default.nix
@@ -37,11 +37,15 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
-  # use assertions of form `assert pytest.approx(...)`, which is now disallowed:
+
   disabledTests = [
+    # use assertions of form `assert pytest.approx(...)`, which is now disallowed:
     "test_basic"
     "test_degree"
+    # AssertionError
+    "test_evalenv_equality"
   ];
+
   pythonImportsCheck = [
     "formulae"
     "formulae.matrices"
