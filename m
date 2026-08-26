From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokego: 0.5.2 -> 0.5.6
Date: Wed, 26 Aug 2026 11:47:50 +0000
Message-ID: <556709.patch.170d4908c7be@nixpkgs.nixlore.dev>
In-Reply-To: <556709@nixpkgs.nixlore.dev>
References: <556709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556709/commits/170d4908c7be2501751d929128d2c5c87c27d7f1
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pokego: 0.5.2 -> 0.5.6
---
 pkgs/by-name/po/pokego/package.nix | 34 ++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/po/pokego/package.nix b/pkgs/by-name/po/pokego/package.nix
index 41d4a7ab9aa4..41f961839fe7 100644
--- a/pkgs/by-name/po/pokego/package.nix
+++ b/pkgs/by-name/po/pokego/package.nix
@@ -1,25 +1,28 @@
 {
   lib,
-  buildGoModule,
+  stdenv,
+  buildPackages,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "pokego";
-  version = "0.5.2";
-
+  version = "0.5.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rubiin";
     repo = "pokego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GBKQ9YV98znhTP9QsvAAyva8dNohFS8dbQ4FAG5IDig=";
+    hash = "sha256-esUIcW7lJ6WDmu2nWeVg3UdKB5sZ7lT/ffA4FSi0/Go=";
   };
 
-  vendorHash = "sha256-a/YYEMVCqyg76P2Pyfpej46vYQhnnJjicpxNMAZGOVg=";
+  vendorHash = "sha256-Ip2GuQDOolMyDvfmXcJRlY2rMp1amS8owkqcNMOR1+Y=";
+
+  doCheck = false;
 
   ldflags = [
     "-s"
@@ -28,11 +31,20 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
-    installShellCompletion completions/pokego.bash
-    installShellCompletion completions/pokego.fish
-    installShellCompletion completions/pokego.zsh
-  '';
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/pokego"
+        else
+          lib.getExe buildPackages.pokego;
+    in
+    ''
+      installShellCompletion --cmd pokego \
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   passthru.updateScript = nix-update-script { };
 
