From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garage: drop openssl build input
Date: Wed, 07 Oct 2026 00:58:56 +0000
Message-ID: <571119.patch.47c669f68097@nixpkgs.nixlore.dev>
In-Reply-To: <571119@nixpkgs.nixlore.dev>
References: <571119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571119/commits/47c669f680979af5bacdb500bc096e30e53cf6cb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an unnecessary input we do not need.
---
 pkgs/tools/filesystems/garage/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index e2af01d8fcc2..8677c074041f 100644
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
