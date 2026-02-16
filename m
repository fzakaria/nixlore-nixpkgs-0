From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diffnav: Install shell completion files
Date: Mon, 16 Feb 2026 20:09:39 +0000
Message-ID: <491135.patch.94cb2b5ebe79@nixpkgs.nixlore.dev>
In-Reply-To: <491135@nixpkgs.nixlore.dev>
References: <491135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491135/commits/94cb2b5ebe7902c90c8e00c84917963d0b563cf4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/di/diffnav/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diffnav/package.nix b/pkgs/by-name/di/diffnav/package.nix
index a230876405d5..f9d2e70276f2 100644
--- a/pkgs/by-name/di/diffnav/package.nix
+++ b/pkgs/by-name/di/diffnav/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   makeBinaryWrapper,
+  installShellFiles,
   delta,
 }:
 
@@ -24,10 +25,17 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    installShellFiles
+  ];
   postInstall = ''
     wrapProgram $out/bin/diffnav \
       --prefix PATH : ${lib.makeBinPath [ delta ]}
+     installShellCompletion --cmd diffnav \
+      --bash <($out/bin/diffnav completion bash) \
+      --fish <($out/bin/diffnav completion fish) \
+      --zsh <($out/bin/diffnav completion zsh)
   '';
 
   meta = {
