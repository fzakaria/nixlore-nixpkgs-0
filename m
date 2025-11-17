From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: remove unnecessary versionAtLeast after postgresql_13 removal
Date: Mon, 17 Nov 2025 10:57:00 +0000
Message-ID: <462544.patch.87e3aac8b84e@nixpkgs.nixlore.dev>
In-Reply-To: <462544@nixpkgs.nixlore.dev>
References: <462544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462544/commits/87e3aac8b84e3a509b7ee863004a6faab688b908
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 5cc4f21ea8db..121bf69973cc 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -158,7 +158,6 @@ let
     let
       atLeast = lib.versionAtLeast version;
       olderThan = lib.versionOlder version;
-      lz4Enabled = atLeast "14";
       zstdEnabled = atLeast "15";
 
       dlSuffix = if olderThan "16" then ".so" else stdenv.hostPlatform.extensions.sharedLibrary;
@@ -281,10 +280,10 @@ let
         openssl
         libxml2
         libuuid
+        lz4
       ]
       ++ lib.optionals icuSupport [ icu ]
       ++ lib.optionals jitSupport [ llvmPackages.llvm ]
-      ++ lib.optionals lz4Enabled [ lz4 ]
       ++ lib.optionals zstdEnabled [ zstd ]
       ++ lib.optionals systemdSupport [ systemdLibs ]
       ++ lib.optionals uringSupport [ liburing ]
@@ -355,10 +354,10 @@ let
           (lib.optionalString systemdSupport "--with-systemd")
           (if stdenv.hostPlatform.isFreeBSD then "--with-uuid=bsd" else "--with-uuid=e2fs")
           (withFeature perlSupport "perl")
+          "--with-lz4"
         ]
         ++ lib.optionals (withBlocksize != null) [ "--with-blocksize=${toString withBlocksize}" ]
         ++ lib.optionals (withWalBlocksize != null) [ "--with-wal-blocksize=${toString withWalBlocksize}" ]
-        ++ lib.optionals lz4Enabled [ "--with-lz4" ]
         ++ lib.optionals zstdEnabled [ "--with-zstd" ]
         ++ lib.optionals uringSupport [ "--with-liburing" ]
         ++ lib.optionals curlSupport [ "--with-libcurl" ]
