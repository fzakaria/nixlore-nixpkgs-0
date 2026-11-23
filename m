From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rsync: fix static build with IDN support
Date: Mon, 23 Nov 2026 18:46:38 +0000
Message-ID: <592212.patch.60433224ced2@nixpkgs.nixlore.dev>
In-Reply-To: <592212@nixpkgs.nixlore.dev>
References: <592212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592212/commits/60433224ced23900890d3611667c7648bfbb25cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christopher Meng <i@cicku.me>
(cherry picked from commit 2e9a6e7f4a347ee7bbc9fe81196f4bf3027b2db7)
---
 pkgs/by-name/rs/rsync/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index ad262489468f..51f3cdcc8cd6 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -7,7 +7,6 @@
   perl,
   python3,
   libiconv,
-  libidn2,
   zlib,
   popt,
 
@@ -15,6 +14,9 @@
 
   enableACLs ? config.rsync.enableACLs or (lib.meta.availableOn stdenv.hostPlatform acl),
   acl,
+  enableIDN ? config.rsync.enableIDN or true,
+  libidn2,
+  libunistring,
   enableLZ4 ? config.rsync.enableLZ4 or true,
   lz4,
   enableOpenSSL ? config.rsync.enableOpenSSL or true,
@@ -69,17 +71,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libiconv
-    libidn2
     zlib
     popt
   ]
   ++ lib.optional enableACLs acl
+  ++ lib.optionals enableIDN ([ libidn2 ] ++ lib.optional stdenv.hostPlatform.isStatic libunistring)
   ++ lib.optional enableZstd zstd
   ++ lib.optional enableLZ4 lz4
   ++ lib.optional enableOpenSSL openssl
   ++ lib.optional enableXXHash xxhash;
 
   configureFlags = [
+    (lib.enableFeature enableIDN "idn")
     (lib.enableFeature enableLZ4 "lz4")
     (lib.enableFeature enableOpenSSL "openssl")
     (lib.enableFeature enableXXHash "xxhash")
@@ -97,6 +100,11 @@ stdenv.mkDerivation (finalAttrs: {
     # fix `multiversioning needs 'ifunc' which is not supported on this target` error
     "--disable-roll-simd"
   ]
+  # configure probes idn2_lookup_ul with only -lidn2, which cannot resolve
+  # libidn2.a's libunistring symbols when linking statically.
+  ++ lib.optionals (enableIDN && stdenv.hostPlatform.isStatic) [
+    "LIBS=-lunistring"
+  ]
   # Linux can hard-link symlinks; configure defaults this check to "no" when
   # cross-compiling (e.g. pkgsStatic) because it cannot run the probe.
   # That leaves hardlink_symlinks false while itemize still reports identical
