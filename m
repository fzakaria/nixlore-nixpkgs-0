From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmer: add shell completions
Date: Mon, 15 Jun 2026 19:03:49 +0000
Message-ID: <532058.patch.2b541e8a58c4@nixpkgs.nixlore.dev>
In-Reply-To: <532058@nixpkgs.nixlore.dev>
References: <532058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532058/commits/2b541e8a58c403a96e1b238d947e36f0fd398e3d
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmer/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
index 32404cf6be01..263cfc2a7422 100644
--- a/pkgs/by-name/wa/wasmer/package.nix
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -9,6 +9,7 @@
   nix-update,
   curl,
   writeShellApplication,
+  installShellFiles,
   llvmPackages_21,
   libffi,
   libxml2,
@@ -83,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     rustPlatform.cargoSetupHook
     rustPlatform.bindgenHook
+    installShellFiles
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
@@ -142,9 +144,19 @@ stdenv.mkDerivation (finalAttrs: {
       V8_LIB_DIR = "${v8Prebuilt}/lib";
     };
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install -Dm755 target/release/libwasmer.dylib $out/lib/libwasmer.dylib
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install -Dm755 target/release/libwasmer.dylib $out/lib/libwasmer.dylib
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      # gen-completions uses argv[0] as the command name, so invoke wasmer with
+      # `exec -a wasmer` to avoid baking the absolute store path into the output
+      # (which produces invalid fish function names that fail to load).
+      installShellCompletion --cmd wasmer \
+        --bash <(exec -a wasmer $out/bin/wasmer gen-completions bash) \
+        --fish <(exec -a wasmer $out/bin/wasmer gen-completions fish) \
+        --zsh <(exec -a wasmer $out/bin/wasmer gen-completions zsh)
+    '';
 
   passthru.updateScript = lib.getExe (writeShellApplication {
     name = "update-wasmer";
