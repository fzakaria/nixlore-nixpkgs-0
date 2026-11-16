From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: install shell completions
Date: Mon, 16 Nov 2026 01:23:34 +0000
Message-ID: <588836.patch.23a7d0a4f073@nixpkgs.nixlore.dev>
In-Reply-To: <588836@nixpkgs.nixlore.dev>
References: <588836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588836/commits/23a7d0a4f073e863ce8c18a919809a9cd9635a96
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index 9ddd3298338f..95e38fbbf1ec 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -3,6 +3,7 @@
   aws-lc,
   cacert,
   fetchFromGitHub,
+  installShellFiles,
   nix-update-script,
   pkg-config,
   rustPlatform,
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   nativeBuildInputs = [
+    installShellFiles
     pkg-config
   ];
 
@@ -40,6 +42,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pup \
+      --bash <($out/bin/pup completions bash) \
+      --zsh <($out/bin/pup completions zsh) \
+      --fish <($out/bin/pup completions fish)
+  '';
+
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
   ];
