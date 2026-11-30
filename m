From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_1: 1.2.0 -> 1.2.2
Date: Mon, 30 Nov 2026 07:48:57 +0000
Message-ID: <595451.patch.7a97fb1601c7@nixpkgs.nixlore.dev>
In-Reply-To: <595451@nixpkgs.nixlore.dev>
References: <595451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595451/commits/7a97fb1601c73f213330848ed27cd51a95fa3863
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stalwartlabs/stalwart/compare/v1.2.0...v1.2.2

Changelog: https://github.com/stalwartlabs/stalwart/blob/v1.2.2/CHANGELOG.md
---
 pkgs/by-name/st/stalwart_1/package.nix     | 8 ++++----
 pkgs/by-name/st/stalwart_1/spam-filter.nix | 4 ++--
 pkgs/by-name/st/stalwart_1/webui.nix       | 6 +++---
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index 66300deb4c22..f7fc858aa5bc 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -22,7 +22,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.2.0";
+  version = "1.2.2";
 
   __structuredAttrs = true;
 
@@ -30,10 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YZbnObGT94N31yQwEwERDeC0QoOOBs6oSxfbptRw1Zc=";
+    hash = "sha256-FVIOEftgj4lLESkYRrcEqFTkPUZAgGU8jD8D6itPFZg=";
   };
 
-  cargoHash = "sha256-2pMTJYkvmc3hryTv0N5aMD2VHiE52ZcCctJqZOC8uU8=";
+  cargoHash = "sha256-OtyYiYoRRyxQ1zuWei0ELlaprg+QfQtEUGEB9tcKhqo=";
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
@@ -66,7 +66,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  # https://github.com/stalwartlabs/stalwart/blob/v1.2.0/.github/workflows/ci.yml#L360
+  # https://github.com/stalwartlabs/stalwart/blob/v1.2.2/.github/workflows/ci.yml#L360
   buildNoDefaultFeatures = true;
   buildFeatures = [
     "sqlite"
diff --git a/pkgs/by-name/st/stalwart_1/spam-filter.nix b/pkgs/by-name/st/stalwart_1/spam-filter.nix
index 0663f150faa6..4ac69691d362 100644
--- a/pkgs/by-name/st/stalwart_1/spam-filter.nix
+++ b/pkgs/by-name/st/stalwart_1/spam-filter.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spam-filter";
-  version = "3.0.4";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "spam-filter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nfhbbUrhuEWFfMm/MwSW4jc1GZ5fdJQxK6S8lLTnrpE=";
+    hash = "sha256-uIcO0VX1c0UfKlqk0Q4dUpm+RIaYcr1xpPSx7SQZcIY=";
   };
 
   __structuredAttrs = true;
diff --git a/pkgs/by-name/st/stalwart_1/webui.nix b/pkgs/by-name/st/stalwart_1/webui.nix
index e2bc0ddf062c..b332d777d5a7 100644
--- a/pkgs/by-name/st/stalwart_1/webui.nix
+++ b/pkgs/by-name/st/stalwart_1/webui.nix
@@ -8,16 +8,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "webui";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "webui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lNyU74O807vdQ0oNYU1PdqdxzNZAl/dU9j6buFCo7C4=";
+    hash = "sha256-/vsRBPPOMVkmAnR410OqBHcT7E9b33Q65aqyf+qr34E=";
   };
 
-  npmDepsHash = "sha256-j9HR3oeJUJBlnAOS4e1pCN6ADmmJHonstrO2y09RyEc=";
+  npmDepsHash = "sha256-Xu2H0isueMvLcEAYakmLvR9mef36La+gNaNyafQimrE=";
   __structuredAttrs = true;
 
   env = {
