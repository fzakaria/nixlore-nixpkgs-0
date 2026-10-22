From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wordpressPackages.plugins.hcaptcha-for-forms-and-more: use cacert bundle instead of vendored bundle
Date: Thu, 22 Oct 2026 21:49:10 +0000
Message-ID: <577543.patch.40c255317a74@nixpkgs.nixlore.dev>
In-Reply-To: <577543@nixpkgs.nixlore.dev>
References: <577543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577543/commits/40c255317a74d128887b042a7a644b0d5a9ab3ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: https://github.com/NixOS/nixpkgs/issues/576541
Similar to: https://github.com/NixOS/nixpkgs/pull/576572

(cherry picked from commit 360807075e17588f3c2bb21afeaed9b8ba6fd26b)
---
 .../web-apps/wordpress/packages/default.nix     | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index c7630cbeb1a5..d4ba03cbcf14 100644
--- a/pkgs/servers/web-apps/wordpress/packages/default.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/default.nix
@@ -9,6 +9,7 @@
   themes,
   languages,
   callPackage,
+  cacert,
 }:
 
 let
@@ -200,8 +201,18 @@ let
       )
     ) generatedJson;
 
+  overrides = _final: prev: {
+    plugins = prev.plugins // {
+      hcaptcha-for-forms-and-more = prev.plugins.hcaptcha-for-forms-and-more.overrideAttrs {
+        postInstall = ''
+          rm $out/vendor/composer/ca-bundle/res/cacert.pem
+          ln -s ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt $out/vendor/composer/ca-bundle/res/cacert.pem
+        '';
+      };
+    };
+  };
 in
 # This creates an extensible scope.
-lib.recursiveUpdate ((lib.makeExtensible (_: (lib.makeScope newScope packages))).extend (
-  selfWP: superWP: { }
-)) (callPackage ./thirdparty.nix { })
+lib.recursiveUpdate ((lib.makeExtensible (_: (lib.makeScope newScope packages))).extend overrides) (
+  callPackage ./thirdparty.nix { }
+)
