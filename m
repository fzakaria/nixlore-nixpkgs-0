From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.pywebcopy: don't make legacy-cgi optional
Date: Mon, 27 Oct 2025 16:28:45 +0000
Message-ID: <456237.patch.13704f1cf217@nixpkgs.nixlore.dev>
In-Reply-To: <456237@nixpkgs.nixlore.dev>
References: <456237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456237/commits/13704f1cf21720fbf961fabd24caeeace210772e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's null anyway on Python 3.12 and below.
---
 pkgs/development/python-modules/pywebcopy/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
index ebdda05aeead..028a78177ea9 100644
--- a/pkgs/development/python-modules/pywebcopy/default.nix
+++ b/pkgs/development/python-modules/pywebcopy/default.nix
@@ -6,7 +6,6 @@
   legacy-cgi,
   lxml-html-clean,
   pytestCheckHook,
-  pythonAtLeast,
   requests,
   setuptools,
   six,
@@ -28,11 +27,11 @@ buildPythonPackage rec {
 
   dependencies = [
     cachecontrol
+    legacy-cgi
     lxml-html-clean
     requests
     six
-  ]
-  ++ lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
