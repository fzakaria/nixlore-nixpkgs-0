From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: unbreak M154 by using `rust_1_98` and `typescript-go`
Date: Thu, 24 Sep 2026 16:21:33 +0000
Message-ID: <566567.patch.05dd065bf267@nixpkgs.nixlore.dev>
In-Reply-To: <566567@nixpkgs.nixlore.dev>
References: <566567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566567/commits/05dd065bf2679d23415d68dd30102de9a99b4265
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: build failure is specific to 26.05
---
 .../networking/browsers/chromium/common.nix   |  4 +-
 .../networking/browsers/chromium/default.nix  | 37 ++++++++++++++-----
 2 files changed, 29 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 6ddde6f22628..c79a47b5cb89 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -965,8 +965,8 @@ let
         ln -s "${buildPackages.rustc}/bin/rustc" third_party/rust-toolchain/bin/rustc
       ''
       + lib.optionalString (chromiumVersionAtLeast "154") ''
-        mkdir -p third_party/typescript/linux-amd64/src
-        ln -sv ${buildPackages.typescript}/lib/typescript third_party/typescript/linux-amd64/src/lib
+        mkdir -p third_party/typescript/linux-amd64/src/lib
+        ln -sv ${buildPackages.typescript}/bin/tsc third_party/typescript/linux-amd64/src/lib/tsc
 
         mkdir -p third_party/devtools-frontend/src/third_party/esbuild
         ln -sv ${esbuild}/bin/esbuild third_party/devtools-frontend/src/third_party/esbuild/esbuild
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index ea540e01d562..fc5b649c4c3b 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -22,6 +22,7 @@
   lib,
   libkrb5,
   widevine-cdm,
+  rustPackages_1_98,
 
   # package customization
   # Note: enable* flags should not require full rebuilds (i.e. only affect the wrapper)
@@ -52,16 +53,32 @@ let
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
+      // lib.optionalAttrs (lib.versionAtLeast upstream-info.version "154") {
+        buildPackages = buildPackages // {
+          inherit (buildPackages.rustPackages_1_98)
+            rustc
+            cargo
+            rustfmt
+            ;
+          typescript = buildPackages.typescript-go;
+        };
+        pkgsBuildBuild = pkgsBuildBuild // {
+          inherit (pkgsBuildBuild.rustPackages_1_98) rustc;
+        };
+        inherit (rustPackages_1_98) cargo rustPlatform;
+      }
+    );
 
     browser = callPackage ./browser.nix {
       inherit chromiumVersionAtLeast enableWideVine ungoogled;
