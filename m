From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tboot: 1.11.10 -> 1.12.2
Date: Sat, 14 Nov 2026 19:01:33 +0000
Message-ID: <588302.patch.1128a800d00d@nixpkgs.nixlore.dev>
In-Reply-To: <588302@nixpkgs.nixlore.dev>
References: <588302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588302/commits/1128a800d00de3b7328a75d64bc8962011d7ce13
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build
---
 pkgs/by-name/tb/tboot/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tb/tboot/package.nix b/pkgs/by-name/tb/tboot/package.nix
index d96f32f7fe24..07f3a49972f2 100644
--- a/pkgs/by-name/tb/tboot/package.nix
+++ b/pkgs/by-name/tb/tboot/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tboot";
-  version = "1.11.10";
+  version = "1.12.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/tboot/tboot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-X7AOOQ3Vyjhv6FlYTlWFf0PCDl/ABMADNIOlQzL+HyE=";
+    hash = "sha256-MBIT6WUV0rUQ9DTKfIPqpYylwxBv6YLVebNPNDuOBHo=";
   };
 
   buildInputs = [
@@ -34,13 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace docs/Makefile --replace /usr/share /share
   '';
 
-  postPatch = ''
-    # compute the allocated size from the pointed type, to avoid the warning
-    substituteInPlace lcptools-v2/pconf_legacy.c \
-      --replace-fail "digest = malloc(SHA1_DIGEST_SIZE);" \
-        "digest = malloc(sizeof *digest);"
-  '';
-
   installFlags = [ "DESTDIR=$(out)" ];
 
   meta = {
