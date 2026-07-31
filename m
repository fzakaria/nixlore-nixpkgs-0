From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] udiskie: use versionCheckHook
Date: Fri, 31 Jul 2026 18:33:51 +0000
Message-ID: <547865.patch.a640f3c5fda3@nixpkgs.nixlore.dev>
In-Reply-To: <547865@nixpkgs.nixlore.dev>
References: <547865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547865/commits/a640f3c5fda3b41f80071038b879e345fd44ef6d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udiskie/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index 548592463f5a..053f5332b9ad 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -12,9 +12,8 @@
   python3Packages,
   stdenv,
   udisks,
+  versionCheckHook,
   wrapGAppsHook3,
-  testers,
-  udiskie,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -88,9 +87,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytestCheckHook
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = udiskie;
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
 
   meta = {
     homepage = "https://github.com/coldfix/udiskie";
