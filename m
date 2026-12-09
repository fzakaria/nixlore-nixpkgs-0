From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wordpressPackages.plugins.hcaptcha-for-forms-and-more: drop unneccesary cacert patch
Date: Wed, 09 Dec 2026 14:10:44 +0000
Message-ID: <599851.patch.8f8757727358@nixpkgs.nixlore.dev>
In-Reply-To: <599851@nixpkgs.nixlore.dev>
References: <599851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599851/commits/8f87577273581110bfaa8201ede34eb726996100
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18fb76d1147cd2aa09610ed3ae119aa48d664120)
---
 pkgs/servers/web-apps/wordpress/packages/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index 7319042fc37f..248b7b1c448c 100644
--- a/pkgs/servers/web-apps/wordpress/packages/default.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/default.nix
@@ -203,12 +203,6 @@ let
 
   overrides = _final: prev: {
     plugins = prev.plugins // {
-      hcaptcha-for-forms-and-more = prev.plugins.hcaptcha-for-forms-and-more.overrideAttrs {
-        postInstall = ''
-          rm $out/vendor/composer/ca-bundle/res/cacert.pem
-          ln -s ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt $out/vendor/composer/ca-bundle/res/cacert.pem
-        '';
-      };
       wpforms-lite = prev.plugins.wpforms-lite.overrideAttrs {
         postInstall = ''
           rm $out/vendor_prefixed/stripe/stripe-php/data/ca-certificates.crt
