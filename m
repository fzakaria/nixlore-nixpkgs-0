From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove outdated conditional logic
Date: Mon, 21 Jul 2025 00:07:11 +0000
Message-ID: <426524.r3036237182@nixpkgs.nixlore.dev>
In-Reply-To: <426524@nixpkgs.nixlore.dev>
References: <426524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426524#pullrequestreview-3036237182
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wait, no, you forgot two more redundant instances:
```diff
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 7716e68063c8..23c7e5da5b79 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -530,34 +530,6 @@ let
         # preventing compilations of chromium with versions below their intended version, not about running the very
         # exact version or even running a newer version.
         ./patches/chromium-136-nodejs-assert-minimal-version-instead-of-exact-match.patch
-      ]
-      ++ lib.optionals (versionRange "137" "138") [
-        (fetchpatch {
-          # Partial revert of upstream clang+llvm bump revert to fix the following error when building with LLVM < 21:
-          #  clang++: error: unknown argument: '-fextend-variable-liveness=none'
-          # https://chromium-review.googlesource.com/c/chromium/src/+/6514242
-          # Upstream relanded this in M138+ with <https://chromium-review.googlesource.com/c/chromium/src/+/6541127>.
-          name = "chromium-137-llvm-19.patch";
-          url = "https://chromium.googlesource.com/chromium/src/+/ddf8f8a465be2779bd826db57f1299ccd2f3aa25^!?format=TEXT";
-          includes = [ "build/config/compiler/BUILD.gn" ];
-          revert = true;
-          decode = "base64 -d";
-          hash = "sha256-wAR8E4WKMvdkW8DzdKpyNpp4dynIsYAbnJ2MqE8V2o8=";
-        })
-      ]
-      ++ lib.optionals (versionRange "137" "138") [
-        (fetchpatch {
-          # Backport "Fix build with system libpng" that fixes a typo in core/fxcodec/png/png_decoder.cpp that causes
-          # the build to fail at the final linking step.
-          # https://pdfium-review.googlesource.com/c/pdfium/+/132130
-          # Started shipping with M138+.
-          name = "pdfium-Fix-build-with-system-libpng.patch";
-          url = "https://pdfium.googlesource.com/pdfium.git/+/83f11d630aa1cb6d5ceb292364412f7b0585a201^!?format=TEXT";
-          extraPrefix = "third_party/pdfium/";
-          stripLen = 1;
-          decode = "base64 -d";
-          hash = "sha256-lDX0OLdxxTNLtViqEt0luJQ/H0mlvQfV0zbY1Ubqyq0=";
-        })
       ];
 
     postPatch =
```
