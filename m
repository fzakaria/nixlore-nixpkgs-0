From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.git-dummy: fix build on darwin
Date: Thu, 13 Aug 2026 19:59:24 +0000
Message-ID: <552401.patch.43f3c836b7ab@nixpkgs.nixlore.dev>
In-Reply-To: <552401@nixpkgs.nixlore.dev>
References: <552401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552401/commits/43f3c836b7ab6ff5985c0cbe31d45018772ec7fb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/git-dummy/default.nix        | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
index 3090f73161fc..4a5c6e4c3325 100644
--- a/pkgs/development/python-modules/git-dummy/default.nix
+++ b/pkgs/development/python-modules/git-dummy/default.nix
@@ -41,12 +41,17 @@ buildPythonPackage (finalAttrs: {
 
   postInstall =
     # https://github.com/NixOS/nixpkgs/issues/308283
-    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd git-dummy \
-        --bash <($out/bin/git-dummy --show-completion bash) \
-        --fish <($out/bin/git-dummy --show-completion fish) \
-        --zsh <($out/bin/git-dummy --show-completion zsh)
-    '';
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      # Otherwise, typer ignores the requested shell and instead detects it by walking the
+      # process tree, which yields bash on linux and fails outright on darwin:
+      # https://github.com/fastapi/typer/blob/0.25.1/typer/completion.py#L42-L59
+      ''
+        export _TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1
+        installShellCompletion --cmd git-dummy \
+          --bash <($out/bin/git-dummy --show-completion bash) \
+          --fish <($out/bin/git-dummy --show-completion fish) \
+          --zsh <($out/bin/git-dummy --show-completion zsh)
+      '';
 
   # No python tests nor --version flag
   doCheck = false;
