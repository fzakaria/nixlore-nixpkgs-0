From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] hof: fix darwin sandbox build and unbreak
Date: Wed, 02 Dec 2026 03:16:21 +0000
Message-ID: <596391.patch.e395c8957c64@nixpkgs.nixlore.dev>
In-Reply-To: <596391@nixpkgs.nixlore.dev>
References: <596391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596391/commits/e395c8957c64dcf4c6d96114778e235d6952b3c2
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/ho/hof/package.nix | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
index f5884c8649ff..b93a5924bf32 100644
--- a/pkgs/by-name/ho/hof/package.nix
+++ b/pkgs/by-name/ho/hof/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  iana-etc,
   installShellFiles,
-  stdenv,
+  libredirect,
 }:
 
 buildGoModule (finalAttrs: {
@@ -22,19 +24,26 @@ buildGoModule (finalAttrs: {
     ./go-testdeps-modulepath.patch
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin libredirect.hook;
 
   vendorHash = "sha256-mLOWnHzKw/B+jFNuswejEnYbPxFkk95I/BWeHRTH55I=";
 
   subPackages = [ "./cmd/hof" ];
 
-  postInstall = ''
-    local INSTALL="$out/bin/hof"
-    installShellCompletion --cmd hof \
-      --bash <($out/bin/hof completion bash) \
-      --fish <($out/bin/hof completion fish) \
-      --zsh <($out/bin/hof completion zsh)
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
+    ''
+    + ''
+      local INSTALL="$out/bin/hof"
+      installShellCompletion --cmd hof \
+        --bash <($out/bin/hof completion bash) \
+        --fish <($out/bin/hof completion fish) \
+        --zsh <($out/bin/hof completion zsh)
+    '';
 
   meta = {
     homepage = "https://github.com/hofstadter-io/hof";
@@ -42,8 +51,5 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jfvillablanca ];
     mainProgram = "hof";
-    # Broken on darwin for Go toolchain > 1.22, with error:
-    # 'panic: open /etc/protocols: operation not permitted'
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
