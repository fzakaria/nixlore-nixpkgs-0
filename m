From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "vfkit: use lld to avoid trap during linking"
Date: Tue, 21 Jul 2026 02:28:44 +0000
Message-ID: <544049.patch.1ee98495a485@nixpkgs.nixlore.dev>
In-Reply-To: <544049@nixpkgs.nixlore.dev>
References: <544049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544049/commits/1ee98495a485c42f85b148d2f23bed0d010a49c1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 559ebc0633af55d278e4d7f6730c01d9e6ee27c2.
---
 pkgs/by-name/vf/vfkit/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
index dbe208e8b563..0acbe47ce0cf 100644
--- a/pkgs/by-name/vf/vfkit/package.nix
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -5,7 +5,6 @@
   darwin,
   fetchFromGitHub,
   fetchpatch2,
-  llvmPackages,
   nix-update-script,
   testers,
   vfkit,
@@ -34,17 +33,12 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     darwin.sigtool
-    # TODO: Remove this when NixOS/nixpkgs#536365 reaches master.
-    llvmPackages.lld
   ];
 
   buildInputs = [
     apple-sdk_15
   ];
 
-  # TODO: Remove this when NixOS/nixpkgs#536365 reaches master.
-  env.NIX_CFLAGS_LINK = "-fuse-ld=${lib.getExe' llvmPackages.lld "ld64.lld"}";
-
   postFixup = ''
     codesign --entitlements vf.entitlements -f -s - $out/bin/vfkit
   '';
