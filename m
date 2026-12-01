From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] navidrome: fix darwin build and unbreak
Date: Tue, 01 Dec 2026 14:04:19 +0000
Message-ID: <596122.patch.54da37e17427@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122/commits/54da37e17427a48eae3aa663dbaae15e4318a8ec
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/na/navidrome-unwrapped/package.nix | 3 +--
 pkgs/by-name/na/navidrome/package.nix           | 1 +
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
index 644a0f68b146..bb04ceef95e2 100644
--- a/pkgs/by-name/na/navidrome-unwrapped/package.nix
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -29,6 +29,7 @@ buildGo127Module (finalAttrs: {
 
   strictDeps = true;
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   vendorHash = "sha256-VtInoZcG4ehWW4/AcM7+4SDNxFCRPrQ8qrTfQOOFNEg=";
 
@@ -115,8 +116,6 @@ buildGo127Module (finalAttrs: {
       tebriel
       RossSmyth
     ];
-    # Broken on Darwin: sandbox-exec: pattern serialization length exceeds maximum (NixOS/nix#4119)
-    broken = stdenv.hostPlatform.isDarwin;
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "navidrome" finalAttrs.version;
   };
 })
diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index 3738f134271b..a2d5f30b39e9 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -28,6 +28,7 @@ symlinkJoin (finalAttrs: {
   ];
 
   postBuild = lib.optionalString ffmpegSupport ''
+    rm "$out/bin/navidrome"
     makeWrapper ${lib.getExe navidrome-unwrapped} "$out/bin/navidrome" \
       --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
   '';
