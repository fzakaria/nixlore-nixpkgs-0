From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-buildpackage: don't test coverage
Date: Sun, 22 Mar 2026 18:56:17 +0000
Message-ID: <502278.patch.c6eb2c88bab4@nixpkgs.nixlore.dev>
In-Reply-To: <502278@nixpkgs.nixlore.dev>
References: <502278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502278/commits/c6eb2c88bab4169d6827022d6e1b09fd2b51fcd3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-buildpackage/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
index 6f0e6536d09b..8ae0ae6a627c 100644
--- a/pkgs/by-name/gi/git-buildpackage/package.nix
+++ b/pkgs/by-name/gi/git-buildpackage/package.nix
@@ -48,6 +48,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "gbp"
   ];
 
+  # don't add pytest and pytest-cov to setup_requires
+  env.WITHOUT_PYTESTS = true;
+
   nativeCheckInputs = [
     debian-devscripts
     dpkg
@@ -56,8 +59,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     man
   ]
   ++ (with python3Packages; [
-    coverage
-    pytest-cov
+    pytest-cov-stub
     pytestCheckHook
   ]);
 
