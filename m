From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-disk-usage: 0.21.1 -> 0.24.0
Date: Thu, 03 Sep 2026 13:11:01 +0000
Message-ID: <559523.patch.bbcfca74c78a@nixpkgs.nixlore.dev>
In-Reply-To: <559523@nixpkgs.nixlore.dev>
References: <559523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559523/commits/bbcfca74c78ab9b6a8468f61cf3735db41a9c82d
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `versionCheckHook`
Added `checkFlags` to skip a test that requires the /dev dir
Refactored to use `tag` attr instead of `rev` attr
Added manpage and shell completion
---
 .../pa/parallel-disk-usage/package.nix        | 29 ++++++++++++++++---
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-disk-usage/package.nix b/pkgs/by-name/pa/parallel-disk-usage/package.nix
index 73bbe778afe3..c6199ee19f2c 100644
--- a/pkgs/by-name/pa/parallel-disk-usage/package.nix
+++ b/pkgs/by-name/pa/parallel-disk-usage/package.nix
@@ -2,19 +2,40 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  installShellFiles,
+  versionCheckHook,
 }:
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "parallel-disk-usage";
-  version = "0.21.1";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "KSXGitHub";
     repo = "parallel-disk-usage";
-    rev = finalAttrs.version;
-    hash = "sha256-EYveK1p/OWvtY5Q0dDlZwFkVt7u/A0qY0BG/oLgwmfE=";
+    tag = finalAttrs.version;
+    hash = "sha256-fxEiZGdBUYmPcTPDpcwlB8xYcA/zC+HBspNAUpg0Rgg=";
   };
 
-  cargoHash = "sha256-r9lNOElOr4GjzaI1ZZFdc+1i2kC4YVl7n/XR05mdEJA=";
+  cargoHash = "sha256-goPN4O2HfSqyzfvJ8c6NqHSA3+S54tE8SgiYoAaeUW4=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  checkFlags = [
+    "--skip=cross_device_excludes_mount"
+  ];
+
+  postInstall = ''
+    installManPage exports/pdu.1
+
+    installShellCompletion --cmd pdu \
+      --bash exports/completion.bash \
+      --fish exports/completion.fish \
+      --zsh exports/completion.zsh
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Highly parallelized, blazing fast directory tree analyzer";
