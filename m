From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.web: don't make legacy-cgi optional
Date: Mon, 27 Oct 2025 16:28:49 +0000
Message-ID: <456237.patch.5907068fd5fe@nixpkgs.nixlore.dev>
In-Reply-To: <456237@nixpkgs.nixlore.dev>
References: <456237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456237/commits/5907068fd5fe9a4318e923a5454cd5a2ca895ff0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's null anyway on Python 3.12 and below.
---
 pkgs/development/python-modules/web/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/web/default.nix b/pkgs/development/python-modules/web/default.nix
index b79a399aea5d..7cedc0a391c0 100644
--- a/pkgs/development/python-modules/web/default.nix
+++ b/pkgs/development/python-modules/web/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonAtLeast,
   pytestCheckHook,
   cheroot,
   legacy-cgi,
@@ -25,8 +24,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     cheroot
-  ]
-  ++ lib.optional (pythonAtLeast "3.13") legacy-cgi;
+    legacy-cgi
+  ];
 
   # requires multiple running databases
   doCheck = false;
