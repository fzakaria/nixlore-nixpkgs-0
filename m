From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.shtab: install completions for shtab command
Date: Sat, 15 Aug 2026 16:07:54 +0000
Message-ID: <553025.patch.e0ca972c0d49@nixpkgs.nixlore.dev>
In-Reply-To: <553025@nixpkgs.nixlore.dev>
References: <553025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553025/commits/e0ca972c0d49a54407c7104d7c3b707f959964c1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index 9e7d941391ac..fd55235dfd5d 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenvNoCC,
   buildPythonPackage,
   fetchFromGitHub,
+  installShellFiles,
   pytestCheckHook,
   pytest-cov-stub,
   setuptools,
@@ -24,6 +26,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    installShellFiles
     setuptools
     setuptools-scm
   ];
@@ -38,6 +41,14 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "shtab" ];
 
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    for SUPPORTED_SHELL in "bash" "fish" "zsh"; do
+      installShellCompletion \
+        --cmd shtab \
+        "--$SUPPORTED_SHELL" <("$out/bin/shtab" --print-own-completion "$SUPPORTED_SHELL")
+    done
+  '';
+
   meta = {
     description = "Automagic shell tab completion for Python CLI applications";
     mainProgram = "shtab";
