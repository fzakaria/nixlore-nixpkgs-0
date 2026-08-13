From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] git-sim: fix on darwin
Date: Thu, 13 Aug 2026 19:59:26 +0000
Message-ID: <552401.patch.5baa0bef3cc2@nixpkgs.nixlore.dev>
In-Reply-To: <552401@nixpkgs.nixlore.dev>
References: <552401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552401/commits/5baa0bef3cc225a32e706a64333478b77e658d83
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sim/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/git-sim/package.nix b/pkgs/by-name/gi/git-sim/package.nix
index de96bd7613c5..bc6cd307f21e 100644
--- a/pkgs/by-name/gi/git-sim/package.nix
+++ b/pkgs/by-name/gi/git-sim/package.nix
@@ -47,12 +47,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postInstall =
     # https://github.com/NixOS/nixpkgs/issues/308283
-    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd git-sim \
-        --bash <($out/bin/git-sim --show-completion bash) \
-        --fish <($out/bin/git-sim --show-completion fish) \
-        --zsh <($out/bin/git-sim --show-completion zsh)
-    ''
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      # Otherwise, typer ignores the requested shell and instead detects it by walking the
+      # process tree, which yields bash on linux and fails outright on darwin:
+      # https://github.com/fastapi/typer/blob/0.25.1/typer/completion.py#L42-L59
+      ''
+        export _TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1
+        installShellCompletion --cmd git-sim \
+          --bash <($out/bin/git-sim --show-completion bash) \
+          --fish <($out/bin/git-sim --show-completion fish) \
+          --zsh <($out/bin/git-sim --show-completion zsh)
+      ''
     + ''
       ln -s ${lib.getExe python3Packages.git-dummy} $out/bin/
     '';
