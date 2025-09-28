From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] woodpecker-cli: install autocompletion for bash/fish/zsh
Date: Sun, 28 Sep 2025 22:00:17 +0000
Message-ID: <447015.patch.e5504f90deb7@nixpkgs.nixlore.dev>
In-Reply-To: <447015@nixpkgs.nixlore.dev>
References: <447015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447015/commits/e5504f90deb7e2c86efc3f64e020374d9dd479c2
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/woodpecker/cli.nix | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
index 68b4218a60e0..af9f7c1aba2c 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
@@ -1,4 +1,10 @@
-{ buildGoModule, callPackage }:
+{
+  buildGoModule,
+  callPackage,
+  installShellFiles,
+  lib,
+  stdenv,
+}:
 let
   common = callPackage ./common.nix { };
 in
@@ -8,13 +14,23 @@ buildGoModule {
     version
     src
     ldflags
-    postInstall
     vendorHash
     ;
 
   subPackages = "cmd/cli";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   env.CGO_ENABLED = 0;
+  postInstall = ''
+    ${common.postInstall}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd woodpecker-cli \
+      --bash <($out/bin/woodpecker-cli completion bash) \
+      --fish <($out/bin/woodpecker-cli completion fish ) \
+      --zsh <($out/bin/woodpecker-cli completion zsh)
+  '';
 
   meta = common.meta // {
     description = "Command line client for the Woodpecker Continuous Integration server";
