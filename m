From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratspeak: 1.0.34 -> 1.0.40
Date: Wed, 04 Nov 2026 11:33:02 +0000
Message-ID: <583155.patch.adb6ce5eafd9@nixpkgs.nixlore.dev>
In-Reply-To: <583155@nixpkgs.nixlore.dev>
References: <583155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583155/commits/adb6ce5eafd97fbd3720df46aac7883a656e4cdb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ratspeak/Ratspeak/compare/v1.0.34...v1.0.40

Changelog: https://github.com/ratspeak/Ratspeak/releases/tag/v1.0.40
---
 pkgs/by-name/ra/ratspeak/package.nix | 22 +++++++++++-----------
 pkgs/by-name/ra/ratspeak/update.sh   |  4 +++-
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
index 7c2d3d9cf053..3f30917be322 100644
--- a/pkgs/by-name/ra/ratspeak/package.nix
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -26,38 +26,38 @@ let
   rsReticulum = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsReticulum";
-    rev = "1a0a74ad065c3663f634575561e08bfbc838ad9b";
-    hash = "sha256-FTdyMGvO3F+Viu3JQciiHbpiH1CH9WaEpEqW03Xk0JM=";
+    tag = "ratspeak-v1.0.40";
+    hash = "sha256-ylMT47isbfKwDJPmDoqzaYUfgWdZIkZnBuPupRleijw=";
   };
   rsLXMF = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsLXMF";
-    rev = "4917620b21a3f57b9b5970450b61fa05b99cc84f";
-    hash = "sha256-8Vp7bCZkud7315Md7USCAdR/d7j6F+f+jJPdjwWhuWQ=";
+    tag = "ratspeak-v1.0.40";
+    hash = "sha256-4lzyNniGFW9GnS3tNNYQgGNy1L4TmXqrDsqAydr0i7o=";
   };
   rsLXST = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsLXST";
-    rev = "df41edab47082976e1c1df1c8c6d4bbd3ce5463a";
-    hash = "sha256-NgsViiZdgKqebSiLeTCoApK1pQNHxnF34qMS0pM21K8=";
+    tag = "ratspeak-v1.0.40";
+    hash = "sha256-8qLUHVDyGu62Ri6n5fYf/SnH+glNDfSzS4+TUEgERH4=";
   };
   lrgp-rs = fetchFromGitHub {
     owner = "ratspeak";
     repo = "lrgp-rs";
-    rev = "e933b470b89e7ed9a50ed7bcaffc2bfbb9f30842";
-    hash = "sha256-QYWqCMDqgKHw/K/ybvUkQWi+IoTny/umZMJwSPLoPcA=";
+    tag = "ratspeak-v1.0.40";
+    hash = "sha256-5blj3uHqFs4hnIKX49LV2wpLCEutKCM95F7AtrBBNLA=";
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ratspeak";
-  version = "1.0.34";
+  version = "1.0.40";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ratspeak";
     repo = "Ratspeak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qvsp6Vnq8uJjMN5CieNP7NKBb+e4XcX2wC7sz3v1Wv0=";
+    hash = "sha256-OtgTRW/I0tFLoQ6ZBvvoZVSnLj7/y3e5ZuDGQNRr8No=";
   };
 
   # The app expects the protocol repos next to its own checkout.
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     chmod -R u+w rsReticulum rsLXMF rsLXST lrgp-rs
   '';
 
-  cargoHash = "sha256-4CvEAH7+ndVqOey75BjqHei8L34R30YWriIn651V5IU=";
+  cargoHash = "sha256-jkldUxZ76cBYa/7/KGv2M+zeOJJCh1P8RBcp6iuES7Q=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
diff --git a/pkgs/by-name/ra/ratspeak/update.sh b/pkgs/by-name/ra/ratspeak/update.sh
index 66dec65a58d4..f0512006cf3c 100755
--- a/pkgs/by-name/ra/ratspeak/update.sh
+++ b/pkgs/by-name/ra/ratspeak/update.sh
@@ -1,4 +1,6 @@
-#!/usr/bin/env bash
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix git curl cacert jq
+
 # Update ratspeak to the latest upstream release tag.
 #
 # Ratspeak resolves its protocol crates from sibling checkouts, so a version
