From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromium,chromedriver: fix building M144 by using newer nodejs
Date: Wed, 14 Jan 2026 18:44:58 +0000
Message-ID: <480115.patch.fb77d253522d@nixpkgs.nixlore.dev>
In-Reply-To: <480115@nixpkgs.nixlore.dev>
References: <480115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480115/commits/fb77d253522daa66bf92c3fb3cb21bf23d3132d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
[2202/13039] ACTION //third_party/node:check_version(//build/toolchain/linux/unbundle:default)
FAILED: [code=1] gen/third_party/node/check_version_result.txt
[...]
AssertionError [ERR_ASSERTION]: Failed NodeJS version check: Expected at least version 'v24.11.1', but found 'v22.21.1'.
~~~
---
 .../networking/browsers/chromium/default.nix  | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index c0aaf6369ae1..3993ae85e0a2 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -36,6 +36,9 @@
   commandLineArgs ? "",
   pkgsBuildBuild,
   pkgs,
+
+  nodejs_24,
+  pkgsBuildHost,
 }:
 
 let
@@ -71,16 +74,24 @@ let
   chromium = rec {
     inherit stdenv upstream-info;
 
-    mkChromiumDerivation = callPackage ./common.nix {
-      inherit chromiumVersionAtLeast versionRange;
-      inherit
-        proprietaryCodecs
-        cupsSupport
-        pulseSupport
-        ungoogled
-        ;
-      gnChromium = buildPackages.gn.override upstream-info.deps.gn;
-    };
+    mkChromiumDerivation = callPackage ./common.nix (
+      {
+        inherit chromiumVersionAtLeast versionRange;
+        inherit
+          proprietaryCodecs
+          cupsSupport
+          pulseSupport
+          ungoogled
+          ;
+        gnChromium = buildPackages.gn.override upstream-info.deps.gn;
+      }
+      // lib.optionalAttrs (lib.versionAtLeast upstream-info.version "144") {
+        nodejs = nodejs_24;
+        pkgsBuildHost = pkgsBuildHost // {
+          nodejs = pkgsBuildHost.nodejs_24;
+        };
+      }
+    );
 
     browser = callPackage ./browser.nix {
       inherit chromiumVersionAtLeast enableWideVine ungoogled;
