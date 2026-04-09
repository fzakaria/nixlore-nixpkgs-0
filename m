From: "Ton Sharp" <45160296+66Ton99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nerdctl: enable darwin and avoid completion data-root permission issues
Date: Thu, 09 Apr 2026 23:10:23 +0000
Message-ID: <508463.patch.d01a66c966d2@nixpkgs.nixlore.dev>
In-Reply-To: <508463@nixpkgs.nixlore.dev>
References: <508463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508463/commits/d01a66c966d2b1b40c8bff7175ea4258965cabce
X-GitHub-Login: 66Ton99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdctl/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
index 739d361a97c9..11d6dc923d38 100644
--- a/pkgs/by-name/ne/nerdctl/package.nix
+++ b/pkgs/by-name/ne/nerdctl/package.nix
@@ -1,11 +1,12 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   makeWrapper,
   installShellFiles,
   buildkit,
-  cni-plugins,
+  cni-plugins ? null,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   extraPackages ? [ ],
@@ -50,13 +51,14 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/nerdctl \
-      --prefix PATH : "${lib.makeBinPath ([ buildkit ] ++ extraPackages)}" \
-      --prefix CNI_PATH : "${cni-plugins}/bin"
+      --prefix PATH : "${lib.makeBinPath ([ buildkit ] ++ extraPackages)}"${lib.optionalString stdenv.hostPlatform.isLinux '' \
+      --prefix CNI_PATH : "${cni-plugins}/bin"''}
 
+    mkdir -p "$TMPDIR/nerdctl-data"
     installShellCompletion --cmd nerdctl \
-      --bash <($out/bin/nerdctl completion bash) \
-      --fish <($out/bin/nerdctl completion fish) \
-      --zsh <($out/bin/nerdctl completion zsh)
+      --bash <($out/bin/nerdctl --data-root "$TMPDIR/nerdctl-data" completion bash) \
+      --fish <($out/bin/nerdctl --data-root "$TMPDIR/nerdctl-data" completion fish) \
+      --zsh <($out/bin/nerdctl --data-root "$TMPDIR/nerdctl-data" completion zsh)
   '';
 
   doInstallCheck = true;
@@ -82,6 +84,6 @@ buildGoModule (finalAttrs: {
       developer-guy
       jk
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
