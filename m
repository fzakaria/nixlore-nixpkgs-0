From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccextractor: fix build with FFmpeg 7
Date: Thu, 20 Nov 2025 20:22:36 +0000
Message-ID: <463548.patch.642252064ea6@nixpkgs.nixlore.dev>
In-Reply-To: <463548@nixpkgs.nixlore.dev>
References: <463548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463548/commits/642252064ea6d6f2c7ad7b8a61c4f7866be19eca
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The avcodec_close function was deprecated and removed in FFmpeg 7.
Replace it with avcodec_free_context, following the same pattern used
in other nixpkgs packages (loudgain, musly, oven-media-engine).
---
 pkgs/by-name/cc/ccextractor/fix-avcodec-close.patch | 13 +++++++++++++
 pkgs/by-name/cc/ccextractor/package.nix             |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccextractor/fix-avcodec-close.patch

diff --git a/pkgs/by-name/cc/ccextractor/fix-avcodec-close.patch b/pkgs/by-name/cc/ccextractor/fix-avcodec-close.patch
new file mode 100644
index 000000000000..c000d1eed8a9
--- /dev/null
+++ b/pkgs/by-name/cc/ccextractor/fix-avcodec-close.patch
@@ -0,0 +1,13 @@
+diff --git a/src/lib_ccx/hardsubx.c b/src/lib_ccx/hardsubx.c
+index 20b4388..fa6b5fa 100644
+--- a/src/lib_ccx/hardsubx.c
++++ b/src/lib_ccx/hardsubx.c
+@@ -125,7 +125,7 @@ int hardsubx_process_data(struct lib_hardsubx_ctx *ctx, struct lib_ccx_ctx *ctx_
+ 	if (ctx->frame)
+ 		av_frame_free(&ctx->frame);
+ 	if (ctx->rgb_frame)
+ 		av_frame_free(&ctx->rgb_frame);
+-	avcodec_close(ctx->codec_ctx);
++	avcodec_free_context(&ctx->codec_ctx);
+ 	avformat_close_input(&ctx->format_ctx);
+ }
diff --git a/pkgs/by-name/cc/ccextractor/package.nix b/pkgs/by-name/cc/ccextractor/package.nix
index 7d47d17201b6..ce4f958b0803 100644
--- a/pkgs/by-name/cc/ccextractor/package.nix
+++ b/pkgs/by-name/cc/ccextractor/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./remove-default-commit-hash.patch
     ./remove-vendored-libraries.patch
+    ./fix-avcodec-close.patch
   ]
   ++ finalAttrs.cargoDeps.vendorStaging.patches;
 
