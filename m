From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gyroflow: add curl to Darwin build inputs
Date: Tue, 01 Dec 2026 13:33:49 +0000
Message-ID: <596107.patch.06c207c81c40@nixpkgs.nixlore.dev>
In-Reply-To: <596107@nixpkgs.nixlore.dev>
References: <596107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596107/commits/06c207c81c40f5eb71d7420c890afc4b582b9ee9
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gyroflow 1.7.1 weak-links libcurl on macOS. The Nixpkgs Apple SDK removes the libcurl stub, so supply curl explicitly.

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/gy/gyroflow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index d24266d40c2d..730e250ffc43 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -13,6 +13,7 @@
   alsa-lib,
   bash,
   bzip2,
+  curl,
   ffmpeg_7,
   libicns,
   libxml2,
@@ -77,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     bzip2
     libxml2
     zlib
+    curl
   ];
 
   postPatch = ''
