From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wordpressPackages.plugins.wpforms-lite: use cacert bundle instead of vendored bundle
Date: Tue, 20 Oct 2026 22:33:29 +0000
Message-ID: <576579.patch.fd80e2c8002f@nixpkgs.nixlore.dev>
In-Reply-To: <576579@nixpkgs.nixlore.dev>
References: <576579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576579/commits/fd80e2c8002fd311e612c97faef447e466ab40cb
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: https://github.com/NixOS/nixpkgs/issues/576541
Similar to: https://github.com/NixOS/nixpkgs/pull/576572
---
 pkgs/servers/web-apps/wordpress/packages/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index 5a3cad0a3c0d..3e459ea77280 100644
--- a/pkgs/servers/web-apps/wordpress/packages/default.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/default.nix
@@ -209,6 +209,12 @@ let
           ln -s ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt $out/vendor/composer/ca-bundle/res/cacert.pem
         '';
       };
+      wpforms-lite = prev.plugins.wpforms-lite.overrideAttrs {
+        postInstall = ''
+          rm $out/vendor_prefixed/stripe/stripe-php/data/ca-certificates.crt
+          ln -s ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt $out/vendor_prefixed/stripe/stripe-php/data/ca-certificates.crt
+        '';
+      };
     };
   };
 in
