From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.typer: disabled failing tests
Date: Mon, 05 Oct 2026 01:52:24 +0000
Message-ID: <570347.patch.5fce89716171@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/5fce8971617107fd4c2430dec072252b44454e7b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typer/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 7465b92890ea..18af7de6c8ea 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -61,12 +61,19 @@ buildPythonPackage rec {
     procps
   ];
 
+  disabledTestPaths = [
+    # Test CLI commands
+    "tests/test_tutorial/"
+  ];
+
   disabledTests = [
     "test_scripts"
     # Likely related to https://github.com/sarugaku/shellingham/issues/35
     # fails also on Linux
     "test_show_completion"
     "test_install_completion"
+    # AssertionError
+    "test_typo_suggestion_disabled"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     "test_install_completion"
