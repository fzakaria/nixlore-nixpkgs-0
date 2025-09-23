From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gops: install shell completions
Date: Tue, 23 Sep 2025 18:53:49 +0000
Message-ID: <445613.patch.443b4da3aaca@nixpkgs.nixlore.dev>
In-Reply-To: <445613@nixpkgs.nixlore.dev>
References: <445613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445613/commits/443b4da3aacae3699bd4a896a289f7d1be031233
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gops/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/go/gops/package.nix b/pkgs/by-name/go/gops/package.nix
index 0975a213b853..2a38e8e13525 100644
--- a/pkgs/by-name/go/gops/package.nix
+++ b/pkgs/by-name/go/gops/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
+  installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,6 +22,16 @@ buildGoModule (finalAttrs: {
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion \
+      --cmd gops \
+      --bash <($out/bin/gops completion bash) \
+      --fish <($out/bin/gops completion fish) \
+      --zsh <($out/bin/gops completion zsh)
+  '';
+
   meta = with lib; {
     description = "Tool to list and diagnose Go processes currently running on your system";
     mainProgram = "gops";
