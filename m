From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresql: remove unnecessary versionAtLeast after postgresql_13 removal
Date: Sun, 27 Sep 2026 17:00:07 +0000
Message-ID: <567562.patch.da966c8b4ee4@nixpkgs.nixlore.dev>
In-Reply-To: <567562@nixpkgs.nixlore.dev>
References: <567562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567562/commits/da966c8b4ee409f2c3d7f66006f6acde039428e4
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 8332f4d4e2de..5e348f0cc30a 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -122,7 +122,6 @@
 let
   atLeast = lib.versionAtLeast version;
   olderThan = lib.versionOlder version;
-  lz4Enabled = atLeast "14";
   zstdEnabled = atLeast "15";
 
   dlSuffix = if olderThan "16" then ".so" else stdenv.hostPlatform.extensions.sharedLibrary;
@@ -237,10 +236,10 @@ stdenv'.mkDerivation (finalAttrs: {
     openssl
     libxml2
     libuuid
+    lz4
   ]
   ++ lib.optionals icuSupport [ icu ]
   ++ lib.optionals jitSupport [ llvmPackages.llvm ]
-  ++ lib.optionals lz4Enabled [ lz4 ]
   ++ lib.optionals zstdEnabled [ zstd ]
   ++ lib.optionals systemdSupport [ systemdLibs ]
   ++ lib.optionals uringSupport [ liburing ]
@@ -311,10 +310,10 @@ stdenv'.mkDerivation (finalAttrs: {
       (lib.optionalString systemdSupport "--with-systemd")
       (if stdenv.hostPlatform.isFreeBSD then "--with-uuid=bsd" else "--with-uuid=e2fs")
       (withFeature perlSupport "perl")
+      "--with-lz4"
     ]
     ++ lib.optionals (withBlocksize != null) [ "--with-blocksize=${toString withBlocksize}" ]
     ++ lib.optionals (withWalBlocksize != null) [ "--with-wal-blocksize=${toString withWalBlocksize}" ]
-    ++ lib.optionals lz4Enabled [ "--with-lz4" ]
     ++ lib.optionals zstdEnabled [ "--with-zstd" ]
     ++ lib.optionals uringSupport [ "--with-liburing" ]
     ++ lib.optionals curlSupport [ "--with-libcurl" ]
