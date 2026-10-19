From: "Zain Kergaye" <zain@zkergaye.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waypaper-engine: remove null strings patch
Date: Mon, 19 Oct 2026 02:02:22 +0000
Message-ID: <575821.patch.061e92d7498d@nixpkgs.nixlore.dev>
In-Reply-To: <575821@nixpkgs.nixlore.dev>
References: <575821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575821/commits/061e92d7498d37408eaef2f4a057264f30ad6e43
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-null-strings.patch               | 22 -------------------
 pkgs/by-name/wa/waypaper-engine/package.nix   |  7 ------
 2 files changed, 29 deletions(-)
 delete mode 100644 pkgs/by-name/wa/waypaper-engine/0001-fix-null-strings.patch

diff --git a/pkgs/by-name/wa/waypaper-engine/0001-fix-null-strings.patch b/pkgs/by-name/wa/waypaper-engine/0001-fix-null-strings.patch
deleted file mode 100644
index e44aca4fa802..000000000000
--- a/pkgs/by-name/wa/waypaper-engine/0001-fix-null-strings.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 838bedb814a20d0e0b3df98f6708610281560f48 Mon Sep 17 00:00:00 2001
-From: phanirithvij <phanirithvij2000@gmail.com>
-Date: Sun, 7 Jun 2026 18:09:39 +0530
-Subject: [PATCH] fix null strings
-
-Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
----
- src/hooks/useLiveWallpapers.ts | Bin 4054 -> 4056 bytes
- 1 file changed, 0 insertions(+), 0 deletions(-)
-
-diff --git a/src/hooks/useLiveWallpapers.ts b/src/hooks/useLiveWallpapers.ts
-index 4e5010833591915738e8aa8305956df107611187..f4b7a8e3f3494cd0698c7496cecc4a98b124e1de 100644
-GIT binary patch
-delta 23
-ccmca6e?xwQB|B4$!DcJ=HbxMAkVBLm0AH;K3;+NC
-
-delta 21
-ccmca1e@%XaB|9U-W^48~Mn;CshdD&q0ZhyV^#A|>
-
--- 
-2.54.0
-
diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
index d967e59b19f1..6839f3818cb3 100644
--- a/pkgs/by-name/wa/waypaper-engine/package.nix
+++ b/pkgs/by-name/wa/waypaper-engine/package.nix
@@ -5,7 +5,6 @@
   pnpm_11,
   pnpmConfigHook,
   stdenv,
-  gitMinimal,
   fetchFromGitHub,
   electron,
   makeWrapper,
@@ -64,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     pnpmConfigHook
     pnpm
     makeWrapper
-    gitMinimal
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -74,11 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SNhu04e7QPIHjYAvh4s/NfpqeVEGHfTpUzqFelf7gPI=";
   };
 
-  patchPhase = ''
-    # binary patch unsupported by patch command, requires git apply
-    git apply ${./0001-fix-null-strings.patch}
-  '';
-
   buildPhase = ''
     runHook preBuild
 
