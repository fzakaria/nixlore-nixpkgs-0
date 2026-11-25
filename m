From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docling-serve: add autocompletion
Date: Wed, 25 Nov 2026 13:31:06 +0000
Message-ID: <593066.patch.81198443b004@nixpkgs.nixlore.dev>
In-Reply-To: <593066@nixpkgs.nixlore.dev>
References: <593066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593066/commits/81198443b00498061ee31e2740860d7093cb4944
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-serve/default.nix     | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index 915be33e907d..46750e6dd436 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchNpmDeps,
+  installShellFiles,
   nodejs,
   npmHooks,
 
@@ -117,7 +119,10 @@ buildPythonPackage (finalAttrs: {
   };
 
   # Web UI bundle, served when DOCLING_SERVE_ENABLE_UI is set
-  nativeBuildInputs = lib.optionals withUI [
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals withUI [
     nodejs
     npmHooks.npmConfigHook
   ];
@@ -135,6 +140,15 @@ buildPythonPackage (finalAttrs: {
     npm --prefix ui run build
   '';
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # typer otherwise tries to detect the shell from the process tree
+    export _TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1
+    installShellCompletion --cmd docling-serve \
+      --bash <($out/bin/docling-serve --show-completion bash) \
+      --fish <($out/bin/docling-serve --show-completion fish) \
+      --zsh <($out/bin/docling-serve --show-completion zsh)
+  '';
+
   pythonImportsCheck = [
     "docling_serve"
   ];
