From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/49] Revert "terminal-notifier: fix darwin build"
Date: Sun, 28 Jun 2026 16:54:42 +0000
Message-ID: <536365.patch.4378d0d12409@nixpkgs.nixlore.dev>
In-Reply-To: <536365@nixpkgs.nixlore.dev>
References: <536365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536365/commits/4378d0d124097a7c872518f81c25ff7f72da61dd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ld64 issue has been fixed.

This reverts commit 1f1964ac3df2ff2966c91942898204e39cc449ad.
---
 pkgs/by-name/te/terminal-notifier/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index 59cd6469b99d..ecfea7c2fb1d 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   ibtool,
   lib,
-  llvmPackages,
   makeBinaryWrapper,
   stdenv,
   xcbuildHook,
@@ -24,8 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
     ibtool
     makeBinaryWrapper
     xcbuildHook
-    # TODO: Clean up on `staging`
-    llvmPackages.lld
   ];
 
   buildInputs = [
@@ -39,9 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     "Release"
   ];
 
-  # TODO: Clean up on `staging`
-  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
-
   installPhase = ''
     runHook preInstall
 
