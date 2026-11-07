From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoneminder: use cacert bundle instead of vendored CakePHP CA bundle
Date: Sat, 07 Nov 2026 15:57:05 +0000
Message-ID: <584548.patch.592e9d58fb08@nixpkgs.nixlore.dev>
In-Reply-To: <584548@nixpkgs.nixlore.dev>
References: <584548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584548/commits/592e9d58fb08d5575ceee08f63169b23419afab2
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit a6e7c2334c43ba7e3e479e56df5b330aaa72c111)
[peathot@hotmail.com: backport to NixOS 26.05]
---
 pkgs/by-name/zo/zoneminder/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index 532ee1d83605..2d4248a65813 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -6,6 +6,7 @@
   cmake,
   makeWrapper,
   pkg-config,
+  cacert,
   curl,
   ffmpeg,
   glib,
@@ -238,6 +239,9 @@ stdenv.mkDerivation {
     done
 
     ln -s $out/share/zoneminder/www $out/share/zoneminder/www/zm
+
+    rm $out/share/zoneminder/www/api/lib/Cake/Config/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/zoneminder/www/api/lib/Cake/Config/cacert.pem
   '';
 
   meta = {
