From: "Stig Brautaset" <stig@circleci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] circleci-cli: fix cross-compilation and use writableTmpDirAsHomeHook
Date: Mon, 10 Aug 2026 16:13:19 +0000
Message-ID: <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
In-Reply-To: <551184@nixpkgs.nixlore.dev>
References: <551184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551184/commits/90854367dd6639a71e9e320cad54c3bcb58eb5c6
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circleci-cli/package.nix | 29 ++++++++++++++++--------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index 82c0bf79e1a9..b2e563b551ec 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildGoModule,
+  buildPackages,
   installShellFiles,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,7 +23,10 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/circleci" ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
 
   doCheck = false;
 
@@ -30,15 +36,20 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
-  postInstall = ''
-    installShellCompletion --cmd circleci \
-      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash) \
-      --zsh <(HOME=$TMPDIR $out/bin/circleci completion zsh) \
-      --fish <(HOME=$TMPDIR $out/bin/circleci completion fish)
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd circleci \
+        --bash <(${emulator} $out/bin/circleci completion bash) \
+        --zsh <(${emulator} $out/bin/circleci completion zsh) \
+        --fish <(${emulator} $out/bin/circleci completion fish)
 
-    HOME=$TMPDIR $out/bin/circleci man --output $TMPDIR/circleci.1
-    installManPage $TMPDIR/circleci.1
-  '';
+      ${emulator} $out/bin/circleci man --output $TMPDIR/circleci.1
+      installManPage $TMPDIR/circleci.1
+    ''
+  );
 
   meta = {
     # Box blurb edited from the AUR package circleci-cli
