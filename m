From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domain-check: 1.0.2 -> 1.2.1
Date: Sat, 14 Nov 2026 15:08:46 +0000
Message-ID: <588224.patch.c9b38869518e@nixpkgs.nixlore.dev>
In-Reply-To: <588224@nixpkgs.nixlore.dev>
References: <588224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588224/commits/c9b38869518ed9e93ba991d7aff6df113367ddfd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/saidutt46/domain-check/compare/v1.0.2...v1.2.1

Changelog: https://github.com/saidutt46/domain-check/blob/v1.2.1/CHANGELOG.md
---
 pkgs/by-name/do/domain-check/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/domain-check/package.nix b/pkgs/by-name/do/domain-check/package.nix
index bc375829d78e..5d25e82668f3 100644
--- a/pkgs/by-name/do/domain-check/package.nix
+++ b/pkgs/by-name/do/domain-check/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "domain-check";
-  version = "1.0.2";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "saidutt46";
     repo = "domain-check";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+gNuwJ0ohpAqpKygwIjBLpOIrW9QFFdyRo3mAFDbGJs=";
+    hash = "sha256-pHl/v8gnK6pphe/sNUVmA4KMJ6WAvTNLH02cf8amEMs=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-txgOQvoQ6ADD5VqxUrJ1yr4ycje6b6FCOxIMg3he8Gw=";
+  cargoHash = "sha256-eoSxZa7GS8nSzDVLwP6b/Dd0ZSWwme9iXPj/kUOZnk4=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -30,7 +30,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_custom_preset_from_config"
     "--skip=test_env_detailed_info_respected_without_flag"
     # Tests require network access
+    "--skip=example_nl_is_for_sale"
+    "--skip=taken_domain_without_record_is_not_for_sale"
+    "--skip=forsale::tests::annotate_looks_up_unknown_results"
+    "--skip=forsale::tests::dns_lookup_example_nl_without_rdap"
+    "--skip=forsale::tests::dns_lookup_large_rrset_falls_back_to_tcp"
+    "--skip=forsale::tests::failed_check_with_record_becomes_unknown_for_sale"
+    "--skip=test_all_flag_expands_beyond_hardcoded_tlds_with_bootstrap"
     "--skip=test_known_taken_domain_google_com"
+    "--skip=test_only_for_sale_streaming_and_summary"
+    "--skip=test_registered_it_domain_is_taken_via_whois"
   ];
 
   doInstallCheck = true;
