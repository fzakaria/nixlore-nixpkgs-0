From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustPlatform.cargoSetupHook: force system libs for mupdf-sys
Date: Sun, 08 Nov 2026 17:27:19 +0000
Message-ID: <585015.patch.16d92e41c6f4@nixpkgs.nixlore.dev>
In-Reply-To: <585015@nixpkgs.nixlore.dev>
References: <585015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585015/commits/16d92e41c6f404002b73c6c49dd8d36be235646d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../build-support/rust/hooks/cargo-setup-hook.sh | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 6aaee104b493..6923647bbc99 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -151,6 +151,22 @@ cargoUseSystemLibs() {
   # Note that this does not prevent shaderc from being built, as the presence
   # of CARGO_FEATURE_BUILD_FROM_SOURCE takes precedence
   export SHADERC_LIB_DIR="${SHADERC_LIB_DIR:-"$sentinel_dir/lib/shaderc"}"
+
+  # https://github.com/messense/mupdf-rs/blob/d03a17106e0164fe84c6e7fbe415cda20297825f/mupdf-sys/make.rs#L93
+  export CARGO_FEATURE_SYS_LIB_FREETYPE=1;
+  export CARGO_FEATURE_SYS_LIB_GUMBO=1;
+  export CARGO_FEATURE_SYS_LIB_HARFBUZZ=1;
+  export CARGO_FEATURE_SYS_LIB_JBIG2DEC=1;
+  # export CARGO_FEATURE_SYS_LIB_JPEGXR=1;
+  export CARGO_FEATURE_SYS_LIB_LCMS2=1;
+  export CARGO_FEATURE_SYS_LIB_LIBJPEG=1;
+  export CARGO_FEATURE_SYS_LIB_OPENJPEG=1;
+  export CARGO_FEATURE_SYS_LIB_ZLIB=1;
+  export CARGO_FEATURE_SYS_LIB_TESSERACT=1;
+  export CARGO_FEATURE_SYS_LIB_LEPTONICA=1;
+  export CARGO_FEATURE_SYS_LIB_LIBARCHIVE=1;
+  # export CARGO_FEATURE_SYS_LIB_ZXINGCPP=1;
+  export CARGO_FEATURE_SYS_LIB_BROTLI=1;
 }
 
 # Cargo defaults to one job per host CPU. Limit builds that invoke Cargo
