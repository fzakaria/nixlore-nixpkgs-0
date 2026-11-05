From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja: 2.7.1 -> 2.8.0
Date: Thu, 05 Nov 2026 21:08:42 +0000
Message-ID: <583786.patch.e003b352c0f2@nixpkgs.nixlore.dev>
In-Reply-To: <583786@nixpkgs.nixlore.dev>
References: <583786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583786/commits/e003b352c0f2addd8dff95597fd4890139ead21c
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/go-vikunja/vikunja/releases/tag/v2.8.0
https://vikunja.io/changelog/vikunja-2.8.0-was-released/
---
 pkgs/by-name/vi/vikunja/desktop.nix  | 10 +++++-----
 pkgs/by-name/vi/vikunja/frontend.nix | 10 +++++-----
 pkgs/by-name/vi/vikunja/package.nix  |  6 +++---
 3 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja/desktop.nix b/pkgs/by-name/vi/vikunja/desktop.nix
index 43eca6c9fceb..6c2e1aae0f0e 100644
--- a/pkgs/by-name/vi/vikunja/desktop.nix
+++ b/pkgs/by-name/vi/vikunja/desktop.nix
@@ -10,7 +10,7 @@
   makeDesktopItem,
   copyDesktopItems,
   darwin,
-  pnpm_10,
+  pnpm_12,
   pnpmConfigHook,
   nodejs,
   perl,
@@ -33,9 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
       src
       sourceRoot
       ;
-    pnpm = pnpm_10;
-    fetcherVersion = 4;
-    hash = "sha256-bUiLKzZJWGscGiKn0oNaaMbSsW/vF0FNUal5Gv7n278=";
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-ULETUJKnz4y13hic+YD0SX6/gUT2WOseZkQGIKYwLJY=";
   };
 
   env = {
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     nodejs
     perl
-    pnpm_10
+    pnpm_12
     pnpmConfigHook
     frontend
   ]
diff --git a/pkgs/by-name/vi/vikunja/frontend.nix b/pkgs/by-name/vi/vikunja/frontend.nix
index 434a4add7aa7..95fc11ada67c 100644
--- a/pkgs/by-name/vi/vikunja/frontend.nix
+++ b/pkgs/by-name/vi/vikunja/frontend.nix
@@ -5,7 +5,7 @@
   lib,
   stdenv,
   nodejs_24,
-  pnpm_10,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   dart-sass,
@@ -26,16 +26,16 @@ stdenv.mkDerivation (finalAttrs: {
       src
       sourceRoot
       ;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-sYExFie9w5lEzIx21Y6QNrdDAw0Bf3GWyosokIn1xhc=";
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-8Z1kV1sbrAYFVHSb6d4iB6gzPsxk7IDROeYMN9Mjueo=";
   };
 
   nativeBuildInputs = [
     nodejs_24
     dart-sass
     pnpmConfigHook
-    pnpm_10
+    pnpm_12
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index ee879cbd45f2..4c502a27bffb 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -27,7 +27,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "vikunja";
-  version = "2.7.1";
+  version = "2.8.0";
 
   __structuredAttrs = true;
 
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
     owner = "go-vikunja";
     repo = "vikunja";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2al0tCOrqHrbAO+sEXFq3F/Z9OxWhsMhI0/pRjUSE/o=";
+    hash = "sha256-tDroq5hpRd9f3TLvchPtOzEqa5SbpVR39j5A+vT6KRA=";
   };
 
   nativeBuildInputs =
@@ -56,7 +56,7 @@ buildGoModule (finalAttrs: {
       writableTmpDirAsHomeHook
     ];
 
-  vendorHash = "sha256-KNULERGXkog/W3kGck+B/kwN4+CZxqavvI0RKYIj/V4=";
+  vendorHash = "sha256-MSYOufpQKQ96LqjSLOAOHq6Xlrx8gfYTZ9PhEEFyu0U=";
 
   frontend = callPackage ./frontend.nix {
     inherit (finalAttrs) src version;
