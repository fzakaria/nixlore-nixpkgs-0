From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-notifier: fix darwin build
Date: Mon, 13 Jul 2026 06:20:19 +0000
Message-ID: <541326.patch.1f1964ac3df2@nixpkgs.nixlore.dev>
In-Reply-To: <541326@nixpkgs.nixlore.dev>
References: <541326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541326/commits/1f1964ac3df2ff2966c91942898204e39cc449ad
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-notifier/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index ecfea7c2fb1d..59cd6469b99d 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   ibtool,
   lib,
+  llvmPackages,
   makeBinaryWrapper,
   stdenv,
   xcbuildHook,
@@ -23,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     ibtool
     makeBinaryWrapper
     xcbuildHook
+    # TODO: Clean up on `staging`
+    llvmPackages.lld
   ];
 
   buildInputs = [
@@ -36,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     "Release"
   ];
 
+  # TODO: Clean up on `staging`
+  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
+
   installPhase = ''
     runHook preInstall
 
