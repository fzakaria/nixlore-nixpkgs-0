From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] oterm: add shell completions
Date: Sun, 27 Sep 2026 22:39:48 +0000
Message-ID: <567684.patch.d1cf2c286f44@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684/commits/d1cf2c286f44c0e627cf6905be726da5a0f34389
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 36 ++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index d861535c8bf3..45597d63deb4 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
+  installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
@@ -36,21 +37,21 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   dependencies =
     with pythonPackages;
     [
-    aiosql
-    aiosqlite
-    ollama
-    packaging
-    pillow
+      aiosql
+      aiosqlite
+      ollama
+      packaging
+      pillow
       pydantic
       pydantic-ai-harness
       pydantic-ai-slim
-    python-dotenv
+      python-dotenv
       python-multipart
-    textual
-    textual-image
+      textual
+      textual-image
       textual-speedups
-    textualeffects
-    typer
+      textualeffects
+      typer
     ]
     ++ pydantic-ai-slim.optional-dependencies.anthropic
     ++ pydantic-ai-slim.optional-dependencies.bedrock
@@ -74,6 +75,21 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     versionCheckHook
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  preBuild = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd oterm \
+      --bash <(_OTERM_COMPLETE=source_bash $out/bin/oterm) \
+      --fish <(_OTERM_COMPLETE=source_fish $out/bin/oterm) \
+      --zsh  <(_OTERM_COMPLETE=source_zsh  $out/bin/oterm)
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
