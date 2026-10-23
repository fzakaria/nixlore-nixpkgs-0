From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoneminder: use cacert bundle instead of vendored CakePHP CA bundle
Date: Fri, 23 Oct 2026 11:38:31 +0000
Message-ID: <577804.patch.a6e7c2334c43@nixpkgs.nixlore.dev>
In-Reply-To: <577804@nixpkgs.nixlore.dev>
References: <577804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577804/commits/a6e7c2334c43ba7e3e479e56df5b330aaa72c111
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/zo/zoneminder/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index c8ed6602fb6c..a9d4f05b095a 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   pkg-config,
   arp-scan,
+  cacert,
   curl,
   ffmpeg,
   glib,
@@ -261,6 +262,9 @@ stdenv.mkDerivation rec {
 
     ln -s $out/share/zoneminder/www $out/share/zoneminder/www/zm
 
+    rm $out/share/zoneminder/www/api/lib/Cake/Config/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/zoneminder/www/api/lib/Cake/Config/cacert.pem
+
     # Combine configs under $out/etc/zoneminder/conf.d/ into
     # $out/etc/zoneminder/zm.conf, because we patch so that we read from
     # /etc/zoneminder/conf.d instead of $out/zoneminder/conf.d.
