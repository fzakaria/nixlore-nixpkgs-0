From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ceph: fix arrow-cpp-19 build
Date: Wed, 17 Sep 2025 16:03:42 +0000
Message-ID: <443790.patch.355a268de618@nixpkgs.nixlore.dev>
In-Reply-To: <443790@nixpkgs.nixlore.dev>
References: <443790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443790/commits/355a268de618fdb9659b4f667926d48a3e96fda4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ceph is broken for non-arrow-cpp reasons, and I've confirmed that this
builds correctly, so I'm not worried about this change.
---
 pkgs/tools/filesystems/ceph/arrow-cpp-19.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph/arrow-cpp-19.nix b/pkgs/tools/filesystems/ceph/arrow-cpp-19.nix
index d4226feffb52..3815cd9fe16c 100644
--- a/pkgs/tools/filesystems/ceph/arrow-cpp-19.nix
+++ b/pkgs/tools/filesystems/ceph/arrow-cpp-19.nix
@@ -31,7 +31,6 @@
   curl,
   flatbuffers,
   gflags,
-  glog,
   google-cloud-cpp,
   grpc,
   gtest,
@@ -154,7 +153,6 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     flatbuffers
     gflags
-    glog
     gtest
     libbacktrace
     lz4
@@ -213,7 +211,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DARROW_IPC=ON"
     "-DARROW_JEMALLOC=${if enableJemalloc then "ON" else "OFF"}"
     "-DARROW_JSON=ON"
-    "-DARROW_USE_GLOG=ON"
     "-DARROW_WITH_BACKTRACE=ON"
     "-DARROW_WITH_BROTLI=ON"
     "-DARROW_WITH_BZ2=ON"
