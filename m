From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wasmtime: add shell completions
Date: Fri, 05 Sep 2025 19:38:50 +0000
Message-ID: <440501.patch.162020f19869@nixpkgs.nixlore.dev>
In-Reply-To: <440501@nixpkgs.nixlore.dev>
References: <440501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440501/commits/162020f198695e0d2c5b14e28175388580157c2f
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 9539e1252076..d91920bb6051 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -3,7 +3,9 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  buildPackages,
   cmake,
+  installShellFiles,
   versionCheckHook,
   nix-update-script,
   enableShared ? !stdenv.hostPlatform.isStatic,
@@ -37,7 +39,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "dev"
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    installShellFiles
+  ];
 
   doCheck =
     with stdenv.buildPlatform;
@@ -71,6 +76,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
       install_name_tool -id \
         $dev/lib/libwasmtime.dylib \
         $dev/lib/libwasmtime.dylib
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd wasmtime \
+        --bash <("$out/bin/wasmtime" completion bash) \
+        --zsh <("$out/bin/wasmtime" completion zsh) \
+        --fish <("$out/bin/wasmtime" completion fish)
+    ''
+    + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd wasmtime \
+        --bash "${buildPackages.wasmtime}"/share/bash-completion/completions/*.bash \
+        --zsh "${buildPackages.wasmtime}"/share/zsh/site-functions/* \
+        --fish "${buildPackages.wasmtime}"/share/fish/*/*
     '';
 
   nativeInstallCheckInputs = [
