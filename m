From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zope-testbrowser: 8.0 -> 8.1
Date: Sun, 25 Oct 2026 16:41:06 +0000
Message-ID: <578885.patch.f79be5e50b70@nixpkgs.nixlore.dev>
In-Reply-To: <578885@nixpkgs.nixlore.dev>
References: <578885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578885/commits/f79be5e50b705f2de243299cc245684b68a6dd4e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zope.testbrowser/compare/8.0...8.1

Changelog: https://github.com/zopefoundation/zope.testbrowser/blob/refs/tags/8.1/CHANGES.rst
---
 .../development/python-modules/zope-testbrowser/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zope-testbrowser/default.nix b/pkgs/development/python-modules/zope-testbrowser/default.nix
index c1598c60ecab..2185e5ae52db 100644
--- a/pkgs/development/python-modules/zope-testbrowser/default.nix
+++ b/pkgs/development/python-modules/zope-testbrowser/default.nix
@@ -20,19 +20,19 @@
 
 buildPythonPackage rec {
   pname = "zope-testbrowser";
-  version = "8.0";
+  version = "8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.testbrowser";
     tag = version;
-    hash = "sha256-CcNlK7EKYng0GKYTZ2U2slkyQ9wTqwzOXGHt9S5p3L0=";
+    hash = "sha256-Hh4U3706ewuSywizxmZoZO+0EW7lGU7GXU6VZFqPwFY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools ==" "setuptools >="
+      --replace-fail "setuptools >= 78.1.1,< 82" setuptools
 
     # remove test that requires network access
     substituteInPlace src/zope/testbrowser/tests/test_doctests.py \
