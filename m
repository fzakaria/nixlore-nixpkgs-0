From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invoiceplane: use cacert bundle instead of vendored CA bundles
Date: Thu, 22 Oct 2026 00:11:14 +0000
Message-ID: <577129.patch.7d24deaf543d@nixpkgs.nixlore.dev>
In-Reply-To: <577129@nixpkgs.nixlore.dev>
References: <577129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577129/commits/7d24deaf543dfb6f182811882990e4504c3e6e82
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/in/invoiceplane/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
index 7b815c457931..f4a78db1c5f8 100644
--- a/pkgs/by-name/in/invoiceplane/package.nix
+++ b/pkgs/by-name/in/invoiceplane/package.nix
@@ -9,6 +9,7 @@
   yarnInstallHook,
   grunt-cli,
   fetchzip,
+  cacert,
 }:
 let
   version = "1.7.2";
@@ -59,6 +60,11 @@ php.buildComposerProject2 (finalAttrs: {
     mv $out/share/php/invoiceplane/* $out/
     cp -r ${languages}/application/language $out/application/
     rm -r $out/{composer.json,composer.lock,docker-compose.yml,Gruntfile.js,package.json,node_modules,yarn.lock,share}
+
+    for f in application/config/cacert.pem vendor/stripe/stripe-php/data/ca-certificates.crt; do
+      rm $out/$f
+      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/$f
+    done
   '';
 
   passthru.tests = {
