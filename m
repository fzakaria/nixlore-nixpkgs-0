From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monocle: 1.5.0 -> 1.6.0
Date: Sat, 12 Sep 2026 13:14:41 +0000
Message-ID: <562587.patch.1142e03ecc60@nixpkgs.nixlore.dev>
In-Reply-To: <562587@nixpkgs.nixlore.dev>
References: <562587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562587/commits/1142e03ecc6088338f254f2dadb5abb176b2257c
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monocle/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
index 35166d64b086..a197959209c5 100644
--- a/pkgs/by-name/mo/monocle/package.nix
+++ b/pkgs/by-name/mo/monocle/package.nix
@@ -3,32 +3,27 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "monocle";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "bgpkit";
     repo = "monocle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UF4i1Nq0gZIZ2nZy9Lx9yeCVdl3uv5eQo8uVPvKuodE=";
+    hash = "sha256-Z+0YKohmgSNnGtw6yDTrLsx4Q5LFOOyIUt0ji0x18BQ=";
   };
 
-  cargoHash = "sha256-D5khIguUPvUT1Sa/m141BSnT0qkaXDreVpsTNSnH7x4=";
+  cargoHash = "sha256-h/FWi+LmGObU6FEOC0yNRhN8wQS6UzYN7Gxe9YO8fos=";
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   # require internet access
   checkFlags = map (t: "--skip=${t}") [
-    "datasets::as2org::tests::test_crawling"
-    "datasets::ip::tests::test_fetch_ip_info"
-    "datasets::rpki::validator::tests::test_bgp"
-    "datasets::rpki::validator::tests::test_list_asn"
-    "datasets::rpki::validator::tests::test_list_prefix"
-    "datasets::rpki::validator::tests::test_validation"
-    "filters::search::tests::test_build_broker_with_filters"
-    "filters::search::tests::test_pagination_logic"
     "lens::country::tests::test_all"
     "lens::country::tests::test_lookup_by_code"
     "lens::country::tests::test_lookup_by_name"
@@ -37,8 +32,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "lens::ip::tests::test_fetch_ip_info"
     "lens::search::tests::test_build_broker_with_filters"
     "lens::search::tests::test_pagination_logic"
-    "rejects_invalid_historical_rpki_selections"
-    "server::handlers::country::tests::test_country_lens_lookup"
   ];
 
   doInstallCheck = true;
