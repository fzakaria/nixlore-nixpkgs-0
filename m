From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] curl: remove rtmp support
Date: Sun, 06 Sep 2026 08:51:26 +0000
Message-ID: <560469.patch.5e846d5a9d8f@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469/commits/5e846d5a9d8f46b0a7eb83b6b53f70772e0907d0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RTMP support has been removed from upstream:
https://daniel.haxx.se/blog/2026/03/21/bye-bye-rtmp/
---
 pkgs/by-name/cu/curlFull/package.nix    | 1 -
 pkgs/by-name/cu/curlMinimal/package.nix | 4 ----
 2 files changed, 5 deletions(-)

diff --git a/pkgs/by-name/cu/curlFull/package.nix b/pkgs/by-name/cu/curlFull/package.nix
index 5aa1ebb26154..2198e13361ac 100644
--- a/pkgs/by-name/cu/curlFull/package.nix
+++ b/pkgs/by-name/cu/curlFull/package.nix
@@ -8,7 +8,6 @@ curl.override (
     c-aresSupport = true;
     ldapSupport = true;
     gsaslSupport = true;
-    rtmpSupport = true;
     websocketSupport = true;
   }
   // removeAttrs args [ "curl" ]
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 8856f125d1e9..1dc9eb4a7d5d 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -46,8 +46,6 @@
   openssl,
   pslSupport ? false,
   libpsl,
-  rtmpSupport ? false,
-  rtmpdump,
   scpSupport ? zlibSupport && !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin,
   libssh2,
   rustlsSupport ? false,
@@ -189,7 +187,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional ldapSupport openldap
     ++ lib.optional opensslSupport openssl
     ++ lib.optional pslSupport libpsl
-    ++ lib.optional rtmpSupport rtmpdump
     ++ lib.optional scpSupport libssh2
     ++ lib.optional rustlsSupport rustls-ffi
     ++ lib.optional zlibSupport zlib
@@ -213,7 +210,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature opensslSupport "ca-fallback")
     (lib.withFeature http3Support "nghttp3")
     (lib.withFeature http3Support "ngtcp2")
-    (lib.withFeature rtmpSupport "librtmp")
     (lib.withFeature rustlsSupport "rustls")
     (lib.withFeature zstdSupport "zstd")
     (lib.withFeature pslSupport "libpsl")
