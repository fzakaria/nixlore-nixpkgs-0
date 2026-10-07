From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: fix mingw build target
Date: Wed, 07 Oct 2026 23:52:48 +0000
Message-ID: <571545.patch.92e7cd558e8f@nixpkgs.nixlore.dev>
In-Reply-To: <571545@nixpkgs.nixlore.dev>
References: <571545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571545/commits/92e7cd558e8fa6d92fd1f544ae893f060317a792
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MinGW with LLVM compilers (e.g. pkgsCross.ucrtAarch64) do not support
that flag. It causes the configure script to incorrectly miss many of
its checks and the final link step fails, all complaining that this
argument is unknown. Removing it from MinGW targets only, in order to
not disturb any other usages
---
 pkgs/development/libraries/zlib/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 459427ad5ade..136c11d3fe62 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -112,7 +112,12 @@ stdenv.mkDerivation (finalAttrs: {
       );
     }
     //
-      lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
+      lib.optionalAttrs
+        (
+          stdenv.cc.bintools.isLLVM
+          && lib.versionAtLeast stdenv.cc.bintools.version "17"
+          && !stdenv.hostPlatform.isMinGW
+        )
         {
           # https://reviews.llvm.org/D135402
           # Without this flag configure decides that it cannot build shared libraries and does not make a libz.so
