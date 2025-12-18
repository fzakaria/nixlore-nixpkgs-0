From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monocle: 0.9.1 -> 1.0.2
Date: Thu, 18 Dec 2025 14:44:01 +0000
Message-ID: <472049.patch.882ee003e09b@nixpkgs.nixlore.dev>
In-Reply-To: <472049@nixpkgs.nixlore.dev>
References: <472049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472049/commits/882ee003e09b9e64128ad039582e5cbc24ddd5f5
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bgpkit/monocle/compare/v0.9.1...v1.0.2

Changelog: https://github.com/bgpkit/monocle/releases/tag/v1.0.2
---
 pkgs/by-name/mo/monocle/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
index 4225988bd176..dafa7a40a9ce 100644
--- a/pkgs/by-name/mo/monocle/package.nix
+++ b/pkgs/by-name/mo/monocle/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "monocle";
-  version = "0.9.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "bgpkit";
     repo = "monocle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-64oa3rmPR1PFmtGti1LVubO+2lY4VIkdMBKP6/IeyFk=";
+    hash = "sha256-jXjIhAryTD+XpbekBmO2WnzNlCuHAD6VMVv6mB79WEg=";
   };
 
-  cargoHash = "sha256-rSvq+aHI5u0W1RG3JQooljeDmxTHE9ywdPguHdV3T+c=";
+  cargoHash = "sha256-m7Cb1KZUUcOqlVerKkjXx/RrlAfxTk6NmopJT1x+Htg=";
 
   # require internet access
   checkFlags = [
@@ -29,6 +29,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=datasets::rpki::validator::tests::test_validation"
     "--skip=filters::search::tests::test_build_broker_with_filters"
     "--skip=filters::search::tests::test_pagination_logic"
+    "--skip=lens::country::tests::test_all"
+    "--skip=lens::country::tests::test_lookup_by_code"
+    "--skip=lens::country::tests::test_lookup_by_name"
+    "--skip=lens::country::tests::test_lookup_code"
+    "--skip=lens::country::tests::test_search_with_args"
+    "--skip=lens::ip::tests::test_fetch_ip_info"
+    "--skip=lens::search::tests::test_build_broker_with_filters"
+    "--skip=lens::search::tests::test_pagination_logic"
+    "--skip=server::handlers::country::tests::test_country_lens_lookup"
   ];
 
   doInstallCheck = true;
