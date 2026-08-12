From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vicinae: 0.23.2 -> 0.25.0
Date: Wed, 12 Aug 2026 21:05:45 +0000
Message-ID: <552037.patch.e530d4fc30be@nixpkgs.nixlore.dev>
In-Reply-To: <552037@nixpkgs.nixlore.dev>
References: <552037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552037/commits/e530d4fc30be04fb65dceb980ad7cab21d7ae065
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vicinaehq/vicinae/compare/v0.23.2...v0.25.0

Changelog: https://github.com/vicinaehq/vicinae/releases/tag/v0.25.0

qt6.qttools is now needed at build time on all platforms, not just Darwin.

vicinae: add nolight132 as maintainer
---
 pkgs/by-name/vi/vicinae/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 7c3520632e41..e1ff7a1582c6 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.23.2";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/5fGvMWlLlyd5ibK7y1dqIK1MTpLABj3v1M0r/VArww=";
+    hash = "sha256-sK5o7d3Toq38F5uGwx+x6D/ZP6rxTPcjrDlR40WDt9c=";
   };
 
   apiDeps = fetchNpmDeps {
@@ -66,10 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     nodejs
     pkg-config
+    qt6.qttools
     qt6.wrapQtAppsHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    qt6.qttools
     swift
   ];
 
@@ -146,7 +146,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Native, fast, extensible launcher for the desktop";
     homepage = "https://github.com/vicinaehq/vicinae";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ zstg ];
+    maintainers = with lib.maintainers; [
+      zstg
+      nolight132
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "vicinae";
   };
