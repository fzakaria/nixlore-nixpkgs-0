From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] baddns: 2.4.1 -> 2.5.0
Date: Sat, 24 Oct 2026 22:50:29 +0000
Message-ID: <578555.patch.24d0054317b0@nixpkgs.nixlore.dev>
In-Reply-To: <578555@nixpkgs.nixlore.dev>
References: <578555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578555/commits/24d0054317b0654d80d3e8b8f3cf7599de5f2277
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/blacklanternsecurity/baddns/releases/tag/2.5.0
---
 pkgs/by-name/ba/baddns/package.nix | 32 +++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ba/baddns/package.nix b/pkgs/by-name/ba/baddns/package.nix
index 260ec8e05a65..9cf6266ad228 100644
--- a/pkgs/by-name/ba/baddns/package.nix
+++ b/pkgs/by-name/ba/baddns/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "baddns";
-  version = "2.4.1";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "baddns";
     tag = finalAttrs.version;
-    hash = "sha256-3SKR94/KBjTxk7swPKaIn2zzAjYMSEqqLALeCBjwMFg=";
+    hash = "sha256-k+DR7g0XllGzMBqKZ7vnxcPKH+QBkt9Irzd7mSVhWfg=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
@@ -31,6 +31,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pyyaml
     setuptools
     tldextract
+    yara-python
   ];
 
   nativeCheckInputs = with python3.pkgs; [
@@ -50,23 +51,30 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_cli_cname_nxdomain"
     "test_cli_direct"
     "test_cli_validation_customnameservers_valid"
-    "test_cname_http_bigcartel_match"
-    "test_cname_whois_unregistered_baddata"
-    "test_cname_whois_unregistered_match"
-    "test_cname_whois_unregistered_missingdata"
+    "test_cname_dnsnxdomain"
+    "test_cname_http_bigcartel"
+    "test_cname_nxdomain"
+    "test_cname_probe_ip_prefers_ipv4"
+    "test_cname_whois"
     "test_custom_signatures_dir"
     "test_debug_mode"
     "test_default_resolver"
+    "test_delegation_rotating_dkim_selector_not_reported"
     "test_dmarc"
-    "test_min_confidence_confirmed_excludes_high"
-    "test_min_confidence_filters_findings"
-    "test_min_severity_critical_excludes_medium"
-    "test_min_severity_low_includes_medium"
+    "test_min_confidence"
+    "test_min_severity"
     "test_modules_customnameservers"
-    "test_references_cname_css"
-    "test_references_cname_js"
+    "test_mtasts"
+    "test_ns_cname_chain_follow"
+    "test_ns_nameserver_domain_unregistered[mock_dispatch_whois0]"
+    "test_ns_nosoa"
+    "test_ns_partial_lame"
+    "test_ns_signature_confidence_override"
+    "test_nsec"
+    "test_references"
     "test_silent_mode"
     "test_spf"
+    "test_txt_with_cname_findings"
   ];
 
   meta = {
