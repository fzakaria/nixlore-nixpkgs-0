From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.playwright: don't depend on auditwheel
Date: Sat, 06 Dec 2025 22:49:16 +0000
Message-ID: <468557.patch.e8f609d3c8d3@nixpkgs.nixlore.dev>
In-Reply-To: <468557@nixpkgs.nixlore.dev>
References: <468557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468557/commits/e8f609d3c8d31d21573e58e59f42c572952ddd98
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/playwright/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index c232bf96b9e2..cc80d4947502 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  auditwheel,
   buildPythonPackage,
   gitMinimal,
   greenlet,
@@ -67,8 +66,7 @@ buildPythonPackage rec {
     gitMinimal
     setuptools-scm
     setuptools
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ auditwheel ];
+  ];
 
   pythonRelaxDeps = [
     "greenlet"
