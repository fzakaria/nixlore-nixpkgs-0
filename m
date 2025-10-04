From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virter: install shell completions
Date: Sat, 04 Oct 2025 18:15:18 +0000
Message-ID: <448588.patch.5300ad5cb464@nixpkgs.nixlore.dev>
In-Reply-To: <448588@nixpkgs.nixlore.dev>
References: <448588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448588/commits/5300ad5cb4640339dca63c21c8c09ef0c40185eb
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virter/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/virter/package.nix b/pkgs/by-name/vi/virter/package.nix
index dc51dafaa370..f94417031675 100644
--- a/pkgs/by-name/vi/virter/package.nix
+++ b/pkgs/by-name/vi/virter/package.nix
@@ -1,7 +1,10 @@
 {
   lib,
+  stdenv,
   dnsmasq,
   makeWrapper,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -27,11 +30,21 @@ buildGoModule rec {
     "-X github.com/LINBIT/virter/cmd.githash=builtByNix"
   ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
 
   postInstall = ''
     wrapProgram $out/bin/virter \
       --prefix PATH ":" ${lib.makeBinPath [ dnsmasq ]}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd virter \
+      --bash <($out/bin/virter completion bash) \
+      --fish <($out/bin/virter completion fish) \
+      --zsh <($out/bin/virter completion zsh)
   '';
 
   # requires network access
