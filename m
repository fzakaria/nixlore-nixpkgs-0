From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hexyl: Install man page according to Hexyl README
Date: Sat, 15 Aug 2026 20:22:27 +0000
Message-ID: <553097.patch.cde6ce17cb89@nixpkgs.nixlore.dev>
In-Reply-To: <553097@nixpkgs.nixlore.dev>
References: <553097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553097/commits/cde6ce17cb89d160babdd492f1a3ca3c7aaa51c7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexyl/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hexyl/package.nix b/pkgs/by-name/he/hexyl/package.nix
index d039a6b1ffb5..f4b39771d8bf 100644
--- a/pkgs/by-name/he/hexyl/package.nix
+++ b/pkgs/by-name/he/hexyl/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   versionCheckHook,
   nix-update-script,
+  pandoc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,12 +25,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
     installShellFiles
+    pandoc
   ];
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  # https://github.com/sharkdp/hexyl/blob/6ecc29b9c8c84d08a7e860f7f69c22b113b480ea/README.md?plain=1#L161-L163
+  postInstall = ''
+    installManPage --name hexyl.1 <(pandoc -s -f markdown -t man -o - doc/hexyl.1.md)
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd hexyl \
       --bash <($out/bin/hexyl --completion bash) \
       --fish <($out/bin/hexyl --completion fish) \
