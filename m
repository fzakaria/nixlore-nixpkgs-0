From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zodb: relax setuptools version requirement
Date: Tue, 07 Jul 2026 17:41:29 +0000
Message-ID: <539339.patch.7a89c7c121a4@nixpkgs.nixlore.dev>
In-Reply-To: <539339@nixpkgs.nixlore.dev>
References: <539339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539339/commits/7a89c7c121a499e4db3946eb15d876b38f31a41b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unblocks vulnix on staging-next.
`pythonRelaxDeps` does not seem to work here for
some reason, so use `substituteInPlace` instead.
`setuptools` is a pure build dependency, and the build succeeds.
---
 pkgs/development/python-modules/zodb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/zodb/default.nix b/pkgs/development/python-modules/zodb/default.nix
index a5057f5b0245..a35d8ed7f009 100644
--- a/pkgs/development/python-modules/zodb/default.nix
+++ b/pkgs/development/python-modules/zodb/default.nix
@@ -38,6 +38,9 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     # remove broken test
     rm -vf src/ZODB/tests/testdocumentation.py
+    # remove setuptools version check
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools >= 78.1.1,< 81" "setuptools"
   ''
   + lib.optionalString (pythonAtLeast "3.14") ''
     # remove broken under python 3.14
