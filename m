From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] eternal-terminal: use ctestCheckHook
Date: Fri, 02 Oct 2026 14:05:34 +0000
Message-ID: <569461.patch.4ce979221df0@nixpkgs.nixlore.dev>
In-Reply-To: <569461@nixpkgs.nixlore.dev>
References: <569461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569461/commits/4ce979221df0fc568dcd11d871d64798d151fd67
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/eternal-terminal/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index bcf7ad29f622..3bed71b3143f 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  ctestCheckHook,
   versionCheckHook,
   nix-update-script,
 
@@ -113,6 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
   ];
 
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
   checkInputs = [
     catch2_3
   ];
@@ -129,12 +134,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
-  doInstallCheck = true;
+  disabledTests = [
+    "et-test.LargeInputNoDeadlock"
+  ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  checkPhase = ''
-    ctest --output-on-failure -E 'et-test\.LargeInputNoDeadlock'
-  '';
 
   passthru.updateScript = nix-update-script { };
 
