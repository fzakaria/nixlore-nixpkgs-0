From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] python3Packages.sphinx: avoid shared fixture bytecode writes
Date: Fri, 24 Jul 2026 02:02:40 +0000
Message-ID: <545092.patch.0f20766605f6@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/0f20766605f6dd25bbd450811782d5c954b4e131
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable bytecode generation in shared Sphinx fixture trees.

Assisted-by: Codex
---
 pkgs/development/python-modules/sphinx/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index b6930cbc3a10..dfdc92d0fcfd 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -106,6 +106,12 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  # Parallel autodoc tests import shared test roots while other tests copy them.
+  # Keep transient bytecode files out of those shared inputs.
+  preCheck = ''
+    export PYTHONDONTWRITEBYTECODE=1
+  '';
+
   disabledTestPaths = lib.optionals isPyPy [
     # internals are asserted which are sightly different in PyPy
     "tests/test_ext_autodoc/test_ext_autodoc.py"
