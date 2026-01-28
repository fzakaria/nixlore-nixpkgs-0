From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldr: use pytestCheckHook
Date: Wed, 28 Jan 2026 08:34:07 +0000
Message-ID: <484660.patch.09c9a521d898@nixpkgs.nixlore.dev>
In-Reply-To: <484660@nixpkgs.nixlore.dev>
References: <484660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484660/commits/09c9a521d898d43209a6c01c868dd80059f0d352
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldr/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tl/tldr/package.nix b/pkgs/by-name/tl/tldr/package.nix
index 2d03455de2bf..5dce21705931 100644
--- a/pkgs/by-name/tl/tldr/package.nix
+++ b/pkgs/by-name/tl/tldr/package.nix
@@ -1,9 +1,9 @@
 {
-  stdenv,
   lib,
+  stdenv,
+  python3Packages,
   fetchFromGitHub,
   installShellFiles,
-  python3Packages,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -30,16 +30,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = with python3Packages; [
-    pytest
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    pytest -k 'not test_error_message'
-    runHook postCheck
-  '';
-
-  doCheck = true;
+  disabledTests = [
+    # Requires internet access
+    "test_error_message"
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tldr \
