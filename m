From: "aur3l14no" <muzhi.yu1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustic: use system aws-lc and zstd on darwin too
Date: Tue, 10 Nov 2026 02:01:12 +0000
Message-ID: <585860.patch.3c36e86303ac@nixpkgs.nixlore.dev>
In-Reply-To: <585860@nixpkgs.nixlore.dev>
References: <585860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585860/commits/3c36e86303ac627d0d52be895fca6f417089ae60
X-GitHub-Login: aur3l14no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since cargoSetupHook forces system libraries (#537108), aws-lc-sys
needs aws-lc on every platform, but 8916fddd5d added aws-lc and zstd
for Linux only, so the darwin build still fails with "AWS_LC_SYS_USE_SYSTEM=1
requires a system-installed AWS-LC". Only fuse3 stays Linux-only; the
Linux derivations are unchanged.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/ru/rustic/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
index 26897583e584..84ec5826588b 100644
--- a/pkgs/by-name/ru/rustic/package.nix
+++ b/pkgs/by-name/ru/rustic/package.nix
@@ -33,8 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    fuse3
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ fuse3 ] ++ [
     aws-lc
     zstd
   ];
