From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.servefile: don't make legacy-cgi optional
Date: Mon, 27 Oct 2025 16:28:43 +0000
Message-ID: <456237.patch.814ebb5d7127@nixpkgs.nixlore.dev>
In-Reply-To: <456237@nixpkgs.nixlore.dev>
References: <456237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456237/commits/814ebb5d7127c03d58880ff86e3216b946700004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's null anyway on Python 3.12 and below.
---
 pkgs/development/python-modules/servefile/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
index 1d1c0c175bac..67cd43a9094e 100644
--- a/pkgs/development/python-modules/servefile/default.nix
+++ b/pkgs/development/python-modules/servefile/default.nix
@@ -5,7 +5,6 @@
   lib,
   pyopenssl,
   pytestCheckHook,
-  pythonAtLeast,
   requests,
 }:
 
@@ -22,9 +21,9 @@ buildPythonPackage rec {
   };
 
   dependencies = [
+    legacy-cgi
     pyopenssl
-  ]
-  ++ lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
