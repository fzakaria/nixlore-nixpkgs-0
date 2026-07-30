From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lsof: installShellFiles
Date: Thu, 30 Jul 2026 23:36:33 +0000
Message-ID: <547587.patch.278b1f7dc251@nixpkgs.nixlore.dev>
In-Reply-To: <547587@nixpkgs.nixlore.dev>
References: <547587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547587/commits/278b1f7dc2519c9adef90b91088f75812a431964
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not change the output (modulo path)
---
 pkgs/by-name/ls/lsof/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
index 5395ee475e0f..0e9fd299592f 100644
--- a/pkgs/by-name/ls/lsof/package.nix
+++ b/pkgs/by-name/ls/lsof/package.nix
@@ -9,6 +9,7 @@
   nukeReferences,
   freebsd,
   ed,
+  installShellFiles,
 }:
 
 let
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     which
     ed
+    installShellFiles
   ];
   buildInputs = [ ncurses ];
 
@@ -89,9 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin $out/man/man8
-    cp Lsof.8 $out/man/man8/lsof.8
-    cp lsof $out/bin
+    installManPage --name lsof.8 Lsof.8
+    installBin lsof
     runHook postInstall
   '';
 
