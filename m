From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sizelint: add shell completions
Date: Sun, 08 Mar 2026 18:39:12 +0000
Message-ID: <497982.patch.82211fa0d302@nixpkgs.nixlore.dev>
In-Reply-To: <497982@nixpkgs.nixlore.dev>
References: <497982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497982/commits/82211fa0d30233dc28a53bc5dface719401e4690
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sizelint/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/si/sizelint/package.nix b/pkgs/by-name/si/sizelint/package.nix
index f42f6c1c7b21..88bc1dfd5334 100644
--- a/pkgs/by-name/si/sizelint/package.nix
+++ b/pkgs/by-name/si/sizelint/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
   git,
 }:
 
@@ -16,10 +18,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-1k1+7fVWhflEKyhOlb7kMn2xqeAM6Y5N9uHtOJvVn4A=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   nativeCheckInputs = [ git ];
 
   cargoHash = "sha256-Z+pmlp/0LlKfc4QLosePw7TdLFYe6AnAVOJSw2DzlfI=";
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd sizelint \
+      --bash <($out/bin/sizelint completions bash) \
+      --fish <($out/bin/sizelint completions fish) \
+      --zsh <($out/bin/sizelint completions zsh)
+  '';
+
   meta = {
     description = "Lint your file tree based on file sizes";
     homepage = "https://github.com/a-kenji/sizelint";
