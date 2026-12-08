From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: 3.9.2 -> 3.9.3
Date: Tue, 08 Dec 2026 11:06:32 +0000
Message-ID: <599191.patch.e7716f1efc20@nixpkgs.nixlore.dev>
In-Reply-To: <599191@nixpkgs.nixlore.dev>
References: <599191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599191/commits/e7716f1efc2002851965fa730af3d709dc07eb53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kozea/Radicale/compare/v3.9.2...v3.9.3

Changelog: https://github.com/Kozea/Radicale/releases/tag/v3.9.3
(cherry picked from commit 2b1340b3b9926d2e1837e8e617acd7afcb5dd5dc)
---
 pkgs/by-name/ra/radicale/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 977c43676aa5..c07e9890434a 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -8,33 +8,37 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "radicale";
-  version = "3.9.2";
+  version = "3.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "Radicale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fu9ITFgxEOc/P9PicK3OPV+UD/ZLNuv1RZbktAtggOg=";
+    hash = "sha256-wqnumb/i25CWFYi2LA7YE2phosOzESHzZge7+RAQk84=";
   };
 
   build-system = with python3.pkgs; [
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "passlib"
+  ];
+
   dependencies =
     with python3.pkgs;
     [
       defusedxml
-      libpass
+      passlib
       vobject
       pika
       requests
       ldap3
       python-pam
     ]
-    ++ libpass.optional-dependencies.argon2
-    ++ libpass.optional-dependencies.bcrypt;
+    ++ passlib.optional-dependencies.argon2
+    ++ passlib.optional-dependencies.bcrypt;
 
   optional-dependencies = {
     h2 = [ python3.pkgs.hypercorn ];
