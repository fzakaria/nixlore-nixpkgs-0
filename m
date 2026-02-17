From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monocle: 0.9.1 -> 1.1.0
Date: Tue, 17 Feb 2026 10:08:16 +0000
Message-ID: <491341.patch.4dcfe109eecd@nixpkgs.nixlore.dev>
In-Reply-To: <491341@nixpkgs.nixlore.dev>
References: <491341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491341/commits/4dcfe109eecd6400cbbe1f4b430f94890511b685
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bgpkit/monocle/compare/v0.9.1...v1.1.0

Changelog: https://github.com/bgpkit/monocle/releases/tag/v1.1.0
---
 pkgs/by-name/mo/monocle/package.nix | 33 ++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
index 4225988bd176..04de34596e3e 100644
--- a/pkgs/by-name/mo/monocle/package.nix
+++ b/pkgs/by-name/mo/monocle/package.nix
@@ -8,27 +8,36 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "monocle";
-  version = "0.9.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "bgpkit";
     repo = "monocle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-64oa3rmPR1PFmtGti1LVubO+2lY4VIkdMBKP6/IeyFk=";
+    hash = "sha256-F7z8WZAj00dYfawUiCTLnipkut9QAnXiO8DgIhJ/78U=";
   };
 
-  cargoHash = "sha256-rSvq+aHI5u0W1RG3JQooljeDmxTHE9ywdPguHdV3T+c=";
+  cargoHash = "sha256-+XdOvjQJkeDBH/3XtMX0SCGyji10UgnSme4oZuhwiq8=";
 
   # require internet access
-  checkFlags = [
-    "--skip=datasets::as2org::tests::test_crawling"
-    "--skip=datasets::ip::tests::test_fetch_ip_info"
-    "--skip=datasets::rpki::validator::tests::test_bgp"
-    "--skip=datasets::rpki::validator::tests::test_list_asn"
-    "--skip=datasets::rpki::validator::tests::test_list_prefix"
-    "--skip=datasets::rpki::validator::tests::test_validation"
-    "--skip=filters::search::tests::test_build_broker_with_filters"
-    "--skip=filters::search::tests::test_pagination_logic"
+  checkFlags = map (t: "--skip=${t}") [
+    "datasets::as2org::tests::test_crawling"
+    "datasets::ip::tests::test_fetch_ip_info"
+    "datasets::rpki::validator::tests::test_bgp"
+    "datasets::rpki::validator::tests::test_list_asn"
+    "datasets::rpki::validator::tests::test_list_prefix"
+    "datasets::rpki::validator::tests::test_validation"
+    "filters::search::tests::test_build_broker_with_filters"
+    "filters::search::tests::test_pagination_logic"
+    "lens::country::tests::test_all"
+    "lens::country::tests::test_lookup_by_code"
+    "lens::country::tests::test_lookup_by_name"
+    "lens::country::tests::test_lookup_code"
+    "lens::country::tests::test_search_with_args"
+    "lens::ip::tests::test_fetch_ip_info"
+    "lens::search::tests::test_build_broker_with_filters"
+    "lens::search::tests::test_pagination_logic"
+    "server::handlers::country::tests::test_country_lens_lookup"
   ];
 
   doInstallCheck = true;
