From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wasilibc: enable posix thread-model via opt-in arg
Date: Wed, 30 Jul 2025 12:56:55 +0000
Message-ID: <429596.patch.6a4aac01d9b2@nixpkgs.nixlore.dev>
In-Reply-To: <429596@nixpkgs.nixlore.dev>
References: <429596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429596/commits/6a4aac01d9b272341ace89c1da27cc219f56d407
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/wa/wasilibc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index 91747c477733..9b58b0ca2f05 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -4,6 +4,7 @@
   lib,
   firefox-unwrapped,
   firefox-esr-unwrapped,
+  enablePosixThreads ? false,
 }:
 
 stdenvNoLibc.mkDerivation (finalAttrs: {
@@ -40,6 +41,7 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
       "SYSROOT_LIB:=$SYSROOT_LIB"
       "SYSROOT_INC:=$SYSROOT_INC"
       "SYSROOT_SHARE:=$SYSROOT_SHARE"
+      ${lib.strings.optionalString enablePosixThreads "THREAD_MODEL:=posix"}
     )
   '';
 
