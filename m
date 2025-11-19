From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celluloid: disable youtubeSupport by default
Date: Wed, 19 Nov 2025 08:17:18 +0000
Message-ID: <463121.patch.9571e829011d@nixpkgs.nixlore.dev>
In-Reply-To: <463121@nixpkgs.nixlore.dev>
References: <463121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463121/commits/9571e829011d618550b314ee556c8253edb7dfbc
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now pulls in a binaryNativeCode dep librusty_v8
---
 pkgs/by-name/ce/celluloid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/celluloid/package.nix b/pkgs/by-name/ce/celluloid/package.nix
index 057e6ceb2c57..914259fa74d0 100644
--- a/pkgs/by-name/ce/celluloid/package.nix
+++ b/pkgs/by-name/ce/celluloid/package.nix
@@ -17,7 +17,7 @@
   python3,
   wrapGAppsHook4,
   yt-dlp,
-  youtubeSupport ? true,
+  youtubeSupport ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libadwaita
     libepoxy
-    mpv
+    (mpv.override { inherit youtubeSupport; })
   ];
 
   postPatch = ''
