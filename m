From: "Albin Parou" <albin.parou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fio: add support for libblkio
Date: Sun, 30 Aug 2026 15:26:26 +0000
Message-ID: <558085.patch.599dd7c90897@nixpkgs.nixlore.dev>
In-Reply-To: <558085@nixpkgs.nixlore.dev>
References: <558085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558085/commits/599dd7c90897994bf25070a44758f604a996cd5b
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fio/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
index fa00801749f5..366946d7d738 100644
--- a/pkgs/by-name/fi/fio/package.nix
+++ b/pkgs/by-name/fi/fio/package.nix
@@ -13,6 +13,8 @@
   gnuplot,
   withLibnbd ? stdenv.hostPlatform.isLinux,
   libnbd,
+  withLibblkio ? stdenv.hostPlatform.isLinux,
+  libblkio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,7 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) libaio
-  ++ lib.optional withLibnbd libnbd;
+  ++ lib.optional withLibnbd libnbd
+  ++ lib.optional withLibblkio libblkio;
 
   patches = [
     # https://github.com/axboe/fio/pull/2097
@@ -49,7 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--disable-native"
   ]
-  ++ lib.optional withLibnbd "--enable-libnbd";
+  ++ lib.optional withLibnbd "--enable-libnbd"
+  ++ lib.optional (!withLibblkio) "--disable-libblkio";
 
   dontAddStaticConfigureFlags = true;
 
