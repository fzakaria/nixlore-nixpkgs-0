From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karakeep: 0.35.0 -> 0.36.0
Date: Wed, 09 Dec 2026 16:45:32 +0000
Message-ID: <599918.patch.a74aa3e90cc4@nixpkgs.nixlore.dev>
In-Reply-To: <599918@nixpkgs.nixlore.dev>
References: <599918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599918/commits/a74aa3e90cc4b67a3d1df59419bf5653d91c4be5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/karakeep-app/karakeep/compare/cli/v0.35.0...cli/v0.36.0

Changelog: https://github.com/karakeep-app/karakeep/releases/tag/v0.36.0
(cherry picked from commit bc5abb68cb445c3d321f9171491924d9174752f9)
---
 pkgs/by-name/ka/karakeep/package.nix           |  8 +++++---
 .../ka/karakeep/patches/use-local-font.patch   | 18 ++++++++++++++++++
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 4f4e0f94f59e..3b89c9e6d5a0 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -7,6 +7,7 @@
   nodejs,
   node-gyp,
   gnutar,
+  bricolage-grotesque,
   inter,
   python3,
   srcOnly,
@@ -18,13 +19,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "karakeep";
-  version = "0.35.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "karakeep-app";
     repo = "karakeep";
     tag = "cli/v${finalAttrs.version}";
-    hash = "sha256-YjpgGinZe8kekSEQ9x6ASHbNx3jzY2XM9RzhhqbUnLo=";
+    hash = "sha256-kqYLoVwEYubcrAWJFukrkAVjOA9lPBwejs/v1NCzVeI=";
   };
 
   patches = [
@@ -38,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '"prepare": "husky",' ""
 
     ln -s ${inter}/share/fonts/truetype ./apps/web/app/fonts
+    ln -s ${bricolage-grotesque.webfont}/share/fonts/woff2 ./apps/web/components/wrapped/fonts
 
     substituteInPlace apps/cli/src/commands/dump.ts \
       --replace-fail 'spawn("tar"' 'spawn("${lib.getExe gnutar}"'
@@ -64,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-U/dnNYmYXl6ZJq+w1tZmloi26YcSnFbLTDprHu6RacY=";
+    hash = "sha256-NdJtw0RoGVlXaxGnpPF09P2H+xhfH1antgmUJz0kzFE=";
   };
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/ka/karakeep/patches/use-local-font.patch b/pkgs/by-name/ka/karakeep/patches/use-local-font.patch
index aada2e82a2cc..df9fc6c58544 100644
--- a/pkgs/by-name/ka/karakeep/patches/use-local-font.patch
+++ b/pkgs/by-name/ka/karakeep/patches/use-local-font.patch
@@ -28,3 +28,21 @@ See similar patches:
  });
  
  export const metadata: Metadata = {
+--- a/apps/web/components/wrapped/theme.ts
++++ b/apps/web/components/wrapped/theme.ts
+@@ -1,12 +1,13 @@
+-import { Bricolage_Grotesque } from "next/font/google";
++import localFont from "next/font/local";
+ 
+ // The recap is styled as a two-ink risograph print: blue and fluorescent pink
+ // on cool paper, with the inks multiplied where they overlap. It looks the
+ // same in light and dark mode, the way a printed card would.
+-export const wrappedFont = Bricolage_Grotesque({
++export const wrappedFont = localFont({
+   subsets: ["latin"],
+   axes: ["wdth"],
+   fallback: ["sans-serif"],
++  src: "./fonts/BricolageGrotesque-Regular.woff2",
+ });
+ 
+ export const WRAPPED_COLORS = {
