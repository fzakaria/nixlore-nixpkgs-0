From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] Revert "uv: use only the system CA store"
Date: Mon, 02 Nov 2026 13:11:13 +0000
Message-ID: <582228.patch.13d71709f9c6@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/13d71709f9c6387ef17d7a3aa2d0bf10c823e0ea
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4b3a88b302e666aecf1b158974a8a7e4c390b075.

Not-cherry-picked-because: reverting a backwards-incompatible change
---
 pkgs/by-name/uv/uv/package.nix | 33 ++++++++++++---------------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 03352fa61bc2..d4a12395995d 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -9,7 +9,6 @@
 
   # nativeBuildInputs
   installShellFiles,
-  makeBinaryWrapper,
 
   buildPackages,
   versionCheckHook,
@@ -35,10 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rust-jemalloc-sys
   ];
 
-  nativeBuildInputs = [
-    installShellFiles
-    makeBinaryWrapper
-  ];
+  nativeBuildInputs = [ installShellFiles ];
 
   cargoBuildFlags = [
     "--package"
@@ -48,22 +44,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests require python3
   doCheck = false;
 
-  postInstall =
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-      let
-        emulator = stdenv.hostPlatform.emulator buildPackages;
-      in
-      ''
-        installShellCompletion --cmd uv \
-          --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
-          --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
-          --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
-      ''
-    )
-    # uvx runs the uv next to it, so the wrapper also covers uvx.
-    + ''
-      wrapProgram $out/bin/uv --set-default UV_SYSTEM_CERTS 1
-    '';
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd uv \
+        --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
+        --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
+        --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
+    ''
+  );
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
