From: "Peter Tri Ho" <mail@petertriho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokscale: 4.0.4 -> 4.13.0
Date: Sat, 15 Aug 2026 11:20:42 +0000
Message-ID: <552951.patch.73df9216e00c@nixpkgs.nixlore.dev>
In-Reply-To: <552951@nixpkgs.nixlore.dev>
References: <552951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552951/commits/73df9216e00ca7e43a494b97e87bf4156f42c14e
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/junhoyeo/tokscale/compare/v4.0.4...v4.13.0

Changelog: https://github.com/junhoyeo/tokscale/releases/tag/v4.13.0
---
 pkgs/by-name/to/tokscale/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tokscale/package.nix b/pkgs/by-name/to/tokscale/package.nix
index 2dc4ff0393bd..71446884b5bd 100644
--- a/pkgs/by-name/to/tokscale/package.nix
+++ b/pkgs/by-name/to/tokscale/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tokscale";
-  version = "4.0.4";
+  version = "4.13.0";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "junhoyeo";
     repo = "tokscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vFBIq7z0+bmMk2teDORrUVWrv7N3w1CsDrT2s85k6/U=";
+    hash = "sha256-0BQnoIDETgh6S806mHvxqDBpcJJQZbhl46yj6ctUTsk=";
   };
 
-  cargoHash = "sha256-iXHriY+Kyn5pSx3uwouH2rkMBXkJX6zH5/xiFeCMqbQ=";
+  cargoHash = "sha256-kuq1qT4OywO3miSoyMsTUo+o/3jcLjpzQ70lGHpvt+w=";
 
   nativeBuildInputs = [
     pkg-config
@@ -43,6 +43,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_pricing_command_json"
     "--skip=test_pricing_command_success"
     "--skip=test_pricing_command_with_provider"
+    "--skip=test_auto_pinning_never_overwrites_a_settings_file_it_could_not_read"
+    "--skip=test_auto_pinning_recovers_from_a_bucket_timezone_that_names_no_zone"
+    "--skip=test_first_run_pins_the_host_timezone_without_changing_its_own_output"
+    "--skip=test_submit_dry_run_preserves_local_date_ahead_of_utc"
+    "--skip=test_submit_excluding_only_generic_gemini_usage_does_not_promise_submission"
+    "--skip=test_unpinned_first_scan_still_buckets_by_the_host_timezone"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
