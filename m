From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] glab: fix checkPhase, missing `git`
Date: Sat, 19 Jul 2025 09:17:12 +0000
Message-ID: <426614.patch.1bdf48300a93@nixpkgs.nixlore.dev>
In-Reply-To: <426614@nixpkgs.nixlore.dev>
References: <426614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426614/commits/1bdf48300a937df3928e0fbb5421e01514581bfc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bbe778f5d8fe9357446f9af1b896f232412c50ce)
---
 pkgs/by-name/gl/glab/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index a5c33ad7071b..326b2c8d832d 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -6,6 +6,7 @@
   stdenv,
   nix-update-script,
   writableTmpDirAsHomeHook,
+  gitMinimal,
 }:
 
 buildGoModule (finalAttrs: {
@@ -37,11 +38,10 @@ buildGoModule (finalAttrs: {
     ldflags+=" -X main.commit=$(cat COMMIT)"
   '';
 
+  nativeBuildInputs = [ installShellFiles ];
 
   subPackages = [ "cmd/glab" ];
 
-  nativeBuildInputs = [ installShellFiles ];
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     make manpage
     installManPage share/man/man1/*
@@ -51,7 +51,14 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/glab completion -s zsh)
   '';
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    git init
+  '';
 
   passthru.updateScript = nix-update-script { };
 
