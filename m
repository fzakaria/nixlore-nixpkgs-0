From: "Johan Larsson" <johan@jolars.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomat: enable completion and install man pages
Date: Sat, 29 Nov 2025 22:09:49 +0000
Message-ID: <466400.patch.911b841b1d85@nixpkgs.nixlore.dev>
In-Reply-To: <466400@nixpkgs.nixlore.dev>
References: <466400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466400/commits/911b841b1d850e7d8b75b6279307d614ca9facbc
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/to/tomat/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/to/tomat/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/to/tomat/package.nix b/pkgs/by-name/to/tomat/package.nix
index 5cf6c557f983..5dd57ae11029 100644
--- a/pkgs/by-name/to/tomat/package.nix
+++ b/pkgs/by-name/to/tomat/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
   pkg-config,
   alsa-lib,
 }:
@@ -21,6 +22,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
+    installShellFiles
   ];
 
   buildInputs = [
@@ -34,6 +36,15 @@ rustPlatform.buildRustPackage rec {
     "--skip=integration::"
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd tomat \
+      --bash target/completions/tomat.bash \
+      --fish target/completions/tomat.fish \
+      --zsh target/completions/_tomat
+
+    installManPage target/man/*
+  '';
+
   meta = {
     description = "Pomodoro timer for status bars";
     homepage = "https://github.com/jolars/tomat";
