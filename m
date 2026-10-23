From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delve: fix cross compilation
Date: Fri, 23 Oct 2026 18:29:42 +0000
Message-ID: <577974.patch.15233700ed70@nixpkgs.nixlore.dev>
In-Reply-To: <577974@nixpkgs.nixlore.dev>
References: <577974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577974/commits/15233700ed7037d4c8759443029fba5dc87bcb67
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delve/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/delve/package.nix b/pkgs/by-name/de/delve/package.nix
index b9ab97687229..7df78203bef8 100644
--- a/pkgs/by-name/de/delve/package.nix
+++ b/pkgs/by-name/de/delve/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   nix-update-script,
   installShellFiles,
+  buildPackages,
 }:
 
 buildGoModule (finalAttrs: {
@@ -51,12 +52,22 @@ buildGoModule (finalAttrs: {
     # add symlink for vscode golang extension
     # https://github.com/golang/vscode-go/blob/master/docs/debugging.md#manually-installing-dlv-dap
     ln $out/bin/dlv $out/bin/dlv-dap
-
-    installShellCompletion --cmd dlv \
-      --bash <($out/bin/dlv completion bash) \
-      --fish <($out/bin/dlv completion fish) \
-      --zsh <($out/bin/dlv completion zsh)
-  '';
+  ''
+  + (
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "${placeholder "out"}/bin/dlv"
+        else
+          lib.getExe buildPackages.delve;
+    in
+    ''
+      installShellCompletion --cmd dlv \
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    ''
+  );
 
   # delve doesn't support --version
   doInstallCheck = false;
