From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wordpressPackages.plugins.hcaptcha-for-forms-and-more: use cacert bundle instead of vendored bundle
Date: Tue, 20 Oct 2026 22:33:28 +0000
Message-ID: <576579.patch.360807075e17@nixpkgs.nixlore.dev>
In-Reply-To: <576579@nixpkgs.nixlore.dev>
References: <576579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576579/commits/360807075e17588f3c2bb21afeaed9b8ba6fd26b
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: https://github.com/NixOS/nixpkgs/issues/576541
Similar to: https://github.com/NixOS/nixpkgs/pull/576572
---
 .../web-apps/wordpress/packages/default.nix     | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index 43780dd9362f..5a3cad0a3c0d 100644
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
