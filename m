From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] composer: use cacert for the fallback CA bundle
Date: Wed, 21 Oct 2026 20:37:51 +0000
Message-ID: <576994.patch.a8c1ce493fd3@nixpkgs.nixlore.dev>
In-Reply-To: <576994@nixpkgs.nixlore.dev>
References: <576994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576994/commits/a8c1ce493fd30cf2f141675568965dd2b2833e77
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

composer/ca-bundle uses SSL_CERT_FILE, SSL_CERT_DIR, openssl.cafile and
well-known system paths first. If none of them is usable (for example a
container without /etc/ssl, or a sandbox without cacert), it uses its
vendored res/cacert.pem. That copy does not get cacert updates.

Replace it with a symlink to the cacert bundle.

Ref: #576541

Assisted-by: Claude Code (claude-opus-5)
(cherry picked from commit 62e23afc8386e783753afeb7f2684be41f5661df)
---
 pkgs/development/php-packages/composer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 4084934a6698..9e3bce07dad9 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -5,6 +5,7 @@
   php,
   makeBinaryWrapper,
   _7zz,
+  cacert,
   curl,
   gitMinimal,
   unzip,
@@ -37,6 +38,9 @@ php.buildComposerProject2 (finalAttrs: {
   vendorHash = "sha256-zyHcFkBTCy68hP9yt3clTE5WcOae9VTIPbdgeCArtag=";
 
   postInstall = ''
+    ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt \
+      $out/share/php/composer/vendor/composer/ca-bundle/res/cacert.pem
+
     wrapProgram $out/bin/composer \
       --prefix PATH : ${
         lib.makeBinPath [
