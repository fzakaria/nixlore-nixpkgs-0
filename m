From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wordpressPackages.plugins.wpforms-lite: use cacert bundle instead of vendored bundle
Date: Thu, 22 Oct 2026 21:49:11 +0000
Message-ID: <577543.patch.f8224a839d9e@nixpkgs.nixlore.dev>
In-Reply-To: <577543@nixpkgs.nixlore.dev>
References: <577543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577543/commits/f8224a839d9e9aa19f79b2daae97961e42faa24d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: https://github.com/NixOS/nixpkgs/issues/576541
Similar to: https://github.com/NixOS/nixpkgs/pull/576572

(cherry picked from commit fd80e2c8002fd311e612c97faef447e466ab40cb)
---
 pkgs/servers/web-apps/wordpress/packages/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index d4ba03cbcf14..7319042fc37f 100644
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
