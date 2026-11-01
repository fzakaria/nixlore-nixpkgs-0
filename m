From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxicloud: use system aws-lc and zstd
Date: Sun, 01 Nov 2026 19:25:39 +0000
Message-ID: <581893.patch.4afb9614280c@nixpkgs.nixlore.dev>
In-Reply-To: <581893@nixpkgs.nixlore.dev>
References: <581893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581893/commits/4afb9614280cfd1e8680eeb5daa11ad566db0e91
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxicloud/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ox/oxicloud/package.nix b/pkgs/by-name/ox/oxicloud/package.nix
index 1dd9c2f21ef7..9ee2af94349e 100644
--- a/pkgs/by-name/ox/oxicloud/package.nix
+++ b/pkgs/by-name/ox/oxicloud/package.nix
@@ -2,11 +2,12 @@
   lib,
   fetchFromGitHub,
   makeBinaryWrapper,
-  openssl,
+  aws-lc,
   pkg-config,
   rustPlatform,
   buildNpmPackage,
   ffmpeg-headless,
+  zstd,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -28,7 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     makeBinaryWrapper
   ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
 
   env.OXICLOUD_VERSION = finalAttrs.version;
 
