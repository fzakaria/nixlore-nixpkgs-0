From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.zodb: 6.0.1 -> 6.1
Date: Tue, 18 Nov 2025 01:10:16 +0000
Message-ID: <462746.patch.1ccd8ca4d525@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/1ccd8ca4d5251699340bdb3a0de2bd5dcbabd259
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zodb/compare/6.0.1...6.1

Changelog: https://github.com/zopefoundation/ZODB/blob/6.1/CHANGES.rst
---
 pkgs/development/python-modules/zodb/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zodb/default.nix b/pkgs/development/python-modules/zodb/default.nix
index ed00f0677ca1..49baf1a63efa 100644
--- a/pkgs/development/python-modules/zodb/default.nix
+++ b/pkgs/development/python-modules/zodb/default.nix
@@ -18,18 +18,21 @@
 
 buildPythonPackage rec {
   pname = "zodb";
-  version = "6.0.1";
+  version = "6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zodb";
     tag = version;
-    hash = "sha256-2OK1ezHFEpOMOrpB8Nzf/6+4AlV3S7p11dQHkeMqhoo=";
+    hash = "sha256-O6mu4RWi5qNcPyIgre5+bk4ZGZOZdG1vIdc8HqbfcaQ=";
   };
 
-  # remove broken test
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools ==" "setuptools >="
+
+    # remove broken test
     rm -vf src/ZODB/tests/testdocumentation.py
   '';
 
