From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypipe: pin to ffmpeg_8
Date: Thu, 13 Aug 2026 12:03:46 +0000
Message-ID: <552268.patch.74fe2ec248cf@nixpkgs.nixlore.dev>
In-Reply-To: <552268@nixpkgs.nixlore.dev>
References: <552268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552268/commits/74fe2ec248cf803dcc34f1aec89f6bdfc9bc831c
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypipe/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waypipe/package.nix b/pkgs/by-name/wa/waypipe/package.nix
index eacc5b6cbdc4..708042321bf3 100644
--- a/pkgs/by-name/wa/waypipe/package.nix
+++ b/pkgs/by-name/wa/waypipe/package.nix
@@ -9,7 +9,7 @@
   libgbm,
   lz4,
   zstd,
-  ffmpeg,
+  ffmpeg_8,
   cargo,
   rustc,
   vulkan-headers,
@@ -59,14 +59,15 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     libgbm
     lz4
     zstd
-    ffmpeg
+    # FFmpeg 9 dropped AVVulkanDeviceContext fixed-queue fields that waypipe 0.11.0 still uses.
+    ffmpeg_8
     vulkan-headers
     vulkan-loader
   ];
 
   runtimeDependencies = [
     libgbm
-    ffmpeg.lib
+    ffmpeg_8.lib
     vulkan-loader
   ];
 
