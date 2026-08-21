From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] balena-cli: 25.1.6 -> 25.2.5
Date: Fri, 21 Aug 2026 13:42:41 +0000
Message-ID: <555068.patch.33ec4130dbd2@nixpkgs.nixlore.dev>
In-Reply-To: <555068@nixpkgs.nixlore.dev>
References: <555068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555068/commits/33ec4130dbd23d7fafd70a1db29975f861f5c944
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index ad4f1d1d93ac..19614afc1c60 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
-  version = "25.1.6";
+  version = "25.2.5";
 
   src = fetchFromGitHub {
     owner = "balena-io";
     repo = "balena-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ipl8eK9DpMGd4kyr46QTMUqYfr5ghOY3u5WS1GXVeIw=";
+    hash = "sha256-8o06p2tCxqe95kZRaLlybqUGDbMrlRqF+ITQP8CD75I=";
   };
 
-  npmDepsHash = "sha256-HAOZlCRcPjX0u9GBLaYR03Jb+bvg679MqcGGHkQ2FPM=";
+  npmDepsHash = "sha256-jAG2MXGPqoohfrYkg8lSVQtvD9PBYC1OZLdxR0HS71w=";
 
   makeCacheWritable = true;
 
@@ -38,6 +38,17 @@ buildNpmPackage (finalAttrs: {
     udev
   ];
 
+  env = {
+    # This is a bit heavy handed but resolves errors stemming from the Node.js
+    # USB package, such as
+    #
+    # > /build/source/node_modules/usb/node_modules/node-addon-api/napi-inl.h:1433:8: note: 'std::string_view' is only available from C++17 onwards
+    #
+    # The issue seems to have been resolved upstream but not released yet:
+    # https://github.com/node-usb/node-usb/pull/964
+    CXXFLAGS = "-std=c++20";
+  };
+
   postInstall = ''
     cp ${lib.getExe balena-compose-parser} $out/lib/node_modules/balena-cli/node_modules/@balena/compose-parser/bin/
   '';
