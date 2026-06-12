From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libfaketime: use `CFLAGS` instead of `NIX_CFLAGS_COMPILE`
Date: Fri, 12 Jun 2026 23:14:59 +0000
Message-ID: <531182.patch.e2464bbe5958@nixpkgs.nixlore.dev>
In-Reply-To: <531182@nixpkgs.nixlore.dev>
References: <531182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531182/commits/e2464bbe5958ac199df0e823dcf232cc8272151e
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsLLVM.libfaketime wouldn't link both before or after this change,
but pkgsCross.loongarch64-linux.libfaketime would and gave the same output
after `nix store make-content-addressed` before and after this change.
---
 pkgs/by-name/li/libfaketime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index cf5c047850da..ecdb04678b32 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     PREFIX = placeholder "out";
     LIBDIRNAME = "/lib";
-    NIX_CFLAGS_COMPILE = toString (
+    CFLAGS = toString (
       lib.optionals stdenv.cc.isClang [
         "-Wno-error=cast-function-type"
         "-Wno-error=format-truncation"
