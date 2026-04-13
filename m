From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: Skip -fzero-init-padding-bits on GCC 14
Date: Mon, 13 Apr 2026 19:25:15 +0000
Message-ID: <509686.patch.bdcd56c3d695@nixpkgs.nixlore.dev>
In-Reply-To: <509686@nixpkgs.nixlore.dev>
References: <509686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509686/commits/bdcd56c3d695a19326f3a9374f77ad2ba9b9fa9c
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag is only supported since GCC 15, using it on earlier versions
causes a compiler error.

The flag restores the behaviour of earlier GCC versions when zero
initializing the first member of an union. Therefore, GCC 14 and older
already compile mbedtls the intended way.

Link: https://github.com/NixOS/nixpkgs/pull/504318
Link: https://trofi.github.io/posts/328-c-union-init-and-gcc-15.html
---
 pkgs/development/libraries/mbedtls/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index 2a7f436e9c67..05e42594795a 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     # https://github.com/Mbed-TLS/mbedtls/releases/tag/v3.3.0 below "Requirement changes".
     "-DGEN_FILES=off"
   ]
-  ++ lib.optionals stdenv.cc.isGNU [
+  ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "15.0") [
     # mbedtls widely uses a pattern of starting unions with an
     # unsigned int dummy member, and then initializing those unions to
     # { 0 }.  The problem with this is that it only initializes that
