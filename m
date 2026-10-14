From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garage: drop openssl build input
Date: Wed, 14 Oct 2026 17:09:47 +0000
Message-ID: <574068.patch.241f198ace8f@nixpkgs.nixlore.dev>
In-Reply-To: <574068@nixpkgs.nixlore.dev>
References: <574068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574068/commits/241f198ace8f7d549d1a221d22cd5dbf7f222db4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an unnecessary input we do not need.

(cherry picked from commit 47c669f680979af5bacdb500bc096e30e53cf6cb)
---
 pkgs/tools/filesystems/garage/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 5668b43e8357..c4cacafff5d4 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -5,7 +5,6 @@
   fetchpatch2,
   installShellFiles,
   libsodium,
-  openssl,
   pkg-config,
   protobuf,
   sqlite,
@@ -47,7 +46,6 @@ let
 
       buildInputs = [
         libsodium
-        openssl
         sqlite
         zstd
       ];
@@ -57,7 +55,6 @@ let
       ];
 
       env = {
-        OPENSSL_NO_VENDOR = true;
         SODIUM_USE_PKG_CONFIG = true;
         LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
         ZSTD_SYS_USE_PKG_CONFIG = true;
