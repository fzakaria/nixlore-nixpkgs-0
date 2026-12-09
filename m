From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wordpressPackages.plugins.hcaptcha-for-forms-and-more: drop unneccesary cacert patch
Date: Wed, 09 Dec 2026 14:07:54 +0000
Message-ID: <599850.patch.2dfdc4a0def0@nixpkgs.nixlore.dev>
In-Reply-To: <599850@nixpkgs.nixlore.dev>
References: <599850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599850/commits/2dfdc4a0def0934735629645e39f7fbd3251b39c
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18fb76d1147cd2aa09610ed3ae119aa48d664120)
---
 pkgs/servers/web-apps/wordpress/packages/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index 3e459ea77280..7ee6eadc2a5b 100644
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
