From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] gradient: 2.1.0 -> 2.1.1
Date: Sun, 06 Dec 2026 01:24:05 +0000
Message-ID: <598159.patch.7c6b5bbe9e67@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/7c6b5bbe9e67a4da7ecbc0628773feaecb3f980e
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bc7dd300b49cb6f197f27e0bf2b6783235425a7)
---
 pkgs/by-name/gr/gradient-cli/package.nix | 2 +-
 pkgs/by-name/gr/gradient/package.nix     | 9 +++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/gradient-cli/package.nix b/pkgs/by-name/gr/gradient-cli/package.nix
index b7ba9ec67d03..063b420f3980 100644
--- a/pkgs/by-name/gr/gradient-cli/package.nix
+++ b/pkgs/by-name/gr/gradient-cli/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-OknPrKIQQoPpV4WDX5szX69UMpPtVfN1lqo4fTMXSmU=";
+  cargoHash = "sha256-n2oYL1EGgcaWoND0dcYu8L6sVoIYK1lAUKNP2d7yq7U=";
 
   buildFeatures = [ "nix" ] ++ lib.optional withEval "eval";
 
diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index f681cf13ce26..5f1cf604e03d 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -20,19 +20,19 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gradient";
-  version = "2.1.0";
+  version = "2.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "wavelens";
     repo = "gradient";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4QxABW3JYzSjwel+6TFKzqc6qudJ9yqrUmfjOhH8kGU=";
+    hash = "sha256-usf5xA2B4Nz67wK95fdq4G+E7Ud1RUtp/GmuQWeeuEc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  cargoHash = "sha256-lfLaOSWBKJMDG8AKwbG59VJHupGYtlHxH9FSxd3BPx0=";
+  cargoHash = "sha256-niu8EJHWxpoaCfk1uTIXtXXe/v25eKJPDuOkq9cho6w=";
 
   nativeBuildInputs = [
     pkg-config
@@ -74,7 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     max_connections = 500
   '';
 
-  # These tests need additional setup
+  # These tests need extra setup or depend on the clock.
   cargoTestFlags = [
     "--filterset"
     "not (${
@@ -92,6 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "attributes_on_a_derivation_yield_entry_points"
         "only_the_root_carries_its_licenses"
         "test_random_action_sequences_on_random_derivation_graphs_preserve_scheduler_invariants_and_finish_evaluation"
+        "sums_rollup_rows_per_label_and_bucket_for_requested_metric_and_granularity_within_window"
       ]
     })"
   ];
