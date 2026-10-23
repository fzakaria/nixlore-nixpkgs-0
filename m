From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monica: use cacert bundle instead of vendored CA bundles
Date: Fri, 23 Oct 2026 00:33:46 +0000
Message-ID: <577584.patch.982d97742b2f@nixpkgs.nixlore.dev>
In-Reply-To: <577584@nixpkgs.nixlore.dev>
References: <577584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577584/commits/982d97742b2fed24be614b4601870093d833f592
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mo/monica/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/monica/package.nix b/pkgs/by-name/mo/monica/package.nix
index c77ae96011c0..9267f03cf704 100644
--- a/pkgs/by-name/mo/monica/package.nix
+++ b/pkgs/by-name/mo/monica/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  cacert,
   nixosTests,
   dataDir ? "/var/lib/monica",
 }:
@@ -19,6 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     mkdir $out
     cp -R * $out/
+    rm $out/vendor/composer/ca-bundle/res/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/vendor/composer/ca-bundle/res/cacert.pem
+    rm $out/vendor/stripe/stripe-php/data/ca-certificates.crt
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/vendor/stripe/stripe-php/data/ca-certificates.crt
     rm -rf $out/storage
     ln -s ${dataDir}/.env $out/.env
     ln -s ${dataDir}/storage $out/storage
