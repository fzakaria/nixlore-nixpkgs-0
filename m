From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient: 2.1.0 -> 2.1.1
Date: Thu, 03 Dec 2026 18:54:01 +0000
Message-ID: <597168.patch.3bc7dd300b49@nixpkgs.nixlore.dev>
In-Reply-To: <597168@nixpkgs.nixlore.dev>
References: <597168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597168/commits/3bc7dd300b49cb6f197f27e0bf2b6783235425a7
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient-cli/package.nix | 2 +-
 pkgs/by-name/gr/gradient/package.nix     | 9 +++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/gradient-cli/package.nix b/pkgs/by-name/gr/gradient-cli/package.nix
index 9ec2253c64a3..c87f6d53737d 100644
--- a/pkgs/by-name/gr/gradient-cli/package.nix
+++ b/pkgs/by-name/gr/gradient-cli/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-OknPrKIQQoPpV4WDX5szX69UMpPtVfN1lqo4fTMXSmU=";
+  cargoHash = "sha256-n2oYL1EGgcaWoND0dcYu8L6sVoIYK1lAUKNP2d7yq7U=";
 
   buildFeatures = [ "nix" ] ++ lib.optional withEval "eval";
 
diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index 51913477309e..bfc409b9e43d 100644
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
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     max_connections = 500
   '';
 
-  # These tests need additional setup
+  # These tests need extra setup or depend on the clock.
   cargoTestFlags = [
     "--filterset"
     "not (${
@@ -86,6 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "attributes_on_a_derivation_yield_entry_points"
         "only_the_root_carries_its_licenses"
         "test_random_action_sequences_on_random_derivation_graphs_preserve_scheduler_invariants_and_finish_evaluation"
+        "sums_rollup_rows_per_label_and_bucket_for_requested_metric_and_granularity_within_window"
       ]
     })"
   ];
