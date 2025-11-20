From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croc: 10.3.0 -> 10.3.1, install shell completions
Date: Thu, 20 Nov 2025 21:31:26 +0000
Message-ID: <463562.patch.9dbf2f8d2f72@nixpkgs.nixlore.dev>
In-Reply-To: <463562@nixpkgs.nixlore.dev>
References: <463562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463562/commits/9dbf2f8d2f72e78556d6ac1d417586cd1eaf6a47
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/schollz/croc/compare/v10.3.0...v10.3.1
---
 pkgs/by-name/cr/croc/package.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 52c9f555acf1..eaed61dc285c 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -3,24 +3,41 @@
   buildGoModule,
   fetchFromGitHub,
   callPackage,
+  installShellFiles,
   nixosTests,
+  stdenv,
 }:
 
 buildGoModule rec {
   pname = "croc";
-  version = "10.3.0";
+  version = "10.3.1";
 
   src = fetchFromGitHub {
     owner = "schollz";
     repo = "croc";
     rev = "v${version}";
-    hash = "sha256-5mxrfYAR4kTy9hdbsC7wFdroHf68dknPH3mq4KXG36Y=";
+    hash = "sha256-oNk4ReqteTeWKjsmVPC2yVRv1A9WN9jUbiT40flfM+o=";
   };
 
   vendorHash = "sha256-xEF1vjYQaeDYxcC3FTgR0zCFqvziNIrJVpJJT4o1cVU=";
 
   subPackages = [ "." ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd croc \
+      --bash src/install/bash_autocomplete \
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    --fish <($out/bin/croc generate-fish-completion) \
+  ''
+  + ''
+    --zsh src/install/zsh_autocomplete
+  '';
+
   passthru = {
     tests = {
       local-relay = callPackage ./test-local-relay.nix { };
