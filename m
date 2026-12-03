From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-branchless: libz -> zlib
Date: Thu, 03 Dec 2026 16:03:24 +0000
Message-ID: <597098.patch.c279b542c7f3@nixpkgs.nixlore.dev>
In-Reply-To: <597098@nixpkgs.nixlore.dev>
References: <597098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597098/commits/c279b542c7f3873c4b2953a852d431f50298d93d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-branchless/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
index 9176f5389bb9..4a49ec599d22 100644
--- a/pkgs/by-name/gi/git-branchless/package.nix
+++ b/pkgs/by-name/gi/git-branchless/package.nix
@@ -7,10 +7,10 @@
   pkg-config,
   rustPlatform,
   libgit2,
-  libz,
   sqlite,
   stdenv,
   versionCheckHook,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -38,9 +38,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     ncurses
     libgit2
-    libz
     openssl
     sqlite
+    zlib
   ];
 
   postInstall = lib.optionalString (with stdenv; buildPlatform.canExecute hostPlatform) ''
