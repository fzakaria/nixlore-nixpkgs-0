From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phira-unwrapped: fix build with sys libs
Date: Sat, 07 Nov 2026 22:55:44 +0000
Message-ID: <584732.patch.401c64fdbe2a@nixpkgs.nixlore.dev>
In-Reply-To: <584732@nixpkgs.nixlore.dev>
References: <584732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584732/commits/401c64fdbe2a81e68c27a90ddc4c9c2fe5b35093
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ph/phira-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ph/phira-unwrapped/package.nix b/pkgs/by-name/ph/phira-unwrapped/package.nix
index f1087416b8f8..31f9656474a0 100644
--- a/pkgs/by-name/ph/phira-unwrapped/package.nix
+++ b/pkgs/by-name/ph/phira-unwrapped/package.nix
@@ -10,6 +10,7 @@
   ffmpeg_8,
   alsa-lib,
   gtk3,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     # The handwritten FFI bindings in prpr-avc target FFmpeg 8.
     ffmpeg_8
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib # for crate alsa-sys
