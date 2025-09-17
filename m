From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] arrow-cpp: remove glog support
Date: Wed, 17 Sep 2025 16:03:41 +0000
Message-ID: <443790.patch.b7bcee118b36@nixpkgs.nixlore.dev>
In-Reply-To: <443790@nixpkgs.nixlore.dev>
References: <443790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443790/commits/b7bcee118b360fe80ecae8fcd7355c8af297e1e4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been carried for a while, and since glog is deprecated, remove
this support for now. Upstream is investigating a different, similar
logging library, but this fixes the issue with it for now.
---
 pkgs/by-name/ar/arrow-cpp/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index a239b13feed0..43d40ef17f87 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -25,7 +25,6 @@
   curl,
   flatbuffers,
   gflags,
-  glog,
   google-cloud-cpp,
   grpc,
   gtest,
@@ -140,7 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     flatbuffers
     gflags
-    glog
     gtest
     libbacktrace
     lz4
@@ -208,7 +206,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DARROW_IPC=ON"
     "-DARROW_JEMALLOC=${if enableJemalloc then "ON" else "OFF"}"
     "-DARROW_JSON=ON"
-    "-DARROW_USE_GLOG=ON"
     "-DARROW_WITH_BACKTRACE=ON"
     "-DARROW_WITH_BROTLI=ON"
     "-DARROW_WITH_BZ2=ON"
