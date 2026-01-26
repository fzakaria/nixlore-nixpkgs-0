From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyworktree: add shell completions
Date: Mon, 26 Jan 2026 12:54:22 +0000
Message-ID: <484000.patch.0dcb98ef2c0e@nixpkgs.nixlore.dev>
In-Reply-To: <484000@nixpkgs.nixlore.dev>
References: <484000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484000/commits/0dcb98ef2c0ead294aa6688b413afeb9d3498493
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyworktree/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/la/lazyworktree/package.nix b/pkgs/by-name/la/lazyworktree/package.nix
index 229168542ee1..ef6b3d98bae5 100644
--- a/pkgs/by-name/la/lazyworktree/package.nix
+++ b/pkgs/by-name/la/lazyworktree/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
@@ -31,10 +32,17 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
-  postInstall = ''
-    install -Dm444 shell/functions.shell -t $out/share/lazyworktree
-    installManPage lazyworktree.1
-  '';
+  postInstall =
+    ''
+      install -Dm444 shell/functions.shell -t $out/share/lazyworktree
+      installManPage lazyworktree.1
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd lazyworktree \
+        --bash <($out/bin/lazyworktree completion bash --code) \
+        --zsh <($out/bin/lazyworktree completion zsh --code) \
+        --fish <($out/bin/lazyworktree completion fish --code)
+    '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
