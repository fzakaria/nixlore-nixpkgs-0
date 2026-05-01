From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maigret: 0.5.0 > 0.6.0
Date: Fri, 01 May 2026 08:09:40 +0000
Message-ID: <515338.patch.9a61684bc1b0@nixpkgs.nixlore.dev>
In-Reply-To: <515338@nixpkgs.nixlore.dev>
References: <515338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515338/commits/9a61684bc1b0ab86117bac5f81d560f7db60b52e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/soxoj/maigret/releases/tag/v0.6.0
---
 pkgs/by-name/ma/maigret/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index 6c698831fd91..06969bb1581b 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "maigret";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = "maigret";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y5b7t4ji72o1PXoqEQ0vNHqE1vwdkB/3gtsCj5GZ4Xg=";
+    hash = "sha256-3X8mRgsI0y1F/gUTWeYw83mQJKglJporpw7l9jI1Hvw=";
   };
 
   pythonRelaxDeps = true;
@@ -43,6 +43,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       chardet
       cloudscraper
       colorama
+      curl-cffi
       flask
       html5lib
       idna
@@ -86,18 +87,20 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   disabledTests = [
     # Tests require network access
+    "test_check_features_manually_cloudflare"
+    "test_check_features_manually_success"
+    "test_detect_known_engine"
+    "test_dialog_adds_site_negative"
+    "test_dialog_adds_site_positive"
+    "test_dialog_replace_site"
     "test_extract_ids_from_page"
     "test_import_aiohttp_cookies"
     "test_maigret_results"
     "test_pdf_report"
     "test_self_check_db_negative_enabled"
     "test_self_check_db_positive_enable"
-    "test_detect_known_engine"
-    "test_check_features_manually_success"
-    "test_dialog_adds_site_positive"
-    "test_dialog_replace_site"
-    "test_dialog_adds_site_negative"
-    #
+    "test_twitter_graphql_probe_claimed_vs_unclaimed"
+    # Sandbox issue
     "test_self_check_db"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
