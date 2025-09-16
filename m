From: "Olivier Marty" <omarty@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: add option to use hyperscan or vectorscan
Date: Tue, 16 Sep 2025 16:03:29 +0000
Message-ID: <443480.patch.fbf43397e627@nixpkgs.nixlore.dev>
In-Reply-To: <443480@nixpkgs.nixlore.dev>
References: <443480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443480/commits/fbf43397e6278072ef9b8c09e575929cf2913682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3aa03ba2fcf006adb93fa5df9cae3fd2005dbaa0)
---
 pkgs/by-name/rs/rspamd/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 1e5819b6cac9..98d301979f88 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -15,6 +15,7 @@
   ragel,
   fasttext,
   icu,
+  hyperscan,
   vectorscan,
   jemalloc,
   blas,
@@ -27,10 +28,15 @@
   # Enabling blas support breaks bayes filter training from dovecot in nixos-mailserver tests
   # https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/issues/321
   withBlas ? false,
+  withHyperscan ? false,
   withLuaJIT ? stdenv.hostPlatform.isx86_64,
+  withVectorscan ? true,
   nixosTests,
 }:
 
+assert withHyperscan -> stdenv.hostPlatform.isx86_64;
+assert (!withHyperscan) || (!withVectorscan);
+
 stdenv.mkDerivation rec {
   pname = "rspamd";
   version = "3.11.1";
@@ -66,14 +72,15 @@ stdenv.mkDerivation rec {
     xxHash
     zstd
     libarchive
-    vectorscan
   ]
   ++ lib.optionals withBlas [
     blas
     lapack
   ]
+  ++ lib.optional withHyperscan hyperscan
   ++ lib.optional withLuaJIT luajit
-  ++ lib.optional (!withLuaJIT) lua;
+  ++ lib.optional (!withLuaJIT) lua
+  ++ lib.optional withVectorscan vectorscan;
 
   cmakeFlags = [
     # pcre2 jit seems to cause crashes: https://github.com/NixOS/nixpkgs/pull/181908
