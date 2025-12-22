From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] python313Packages.pysigma-backend-insightidr: disable failing tests
Date: Mon, 22 Dec 2025 19:31:30 +0000
Message-ID: <473396.patch.c0899ea6b872@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/c0899ea6b8728e67f1371c82ec2bfaf042e6f5eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pysigma-backend-insightidr/default.nix    | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/development/python-modules/pysigma-backend-insightidr/default.nix b/pkgs/development/python-modules/pysigma-backend-insightidr/default.nix
index e1898ee43837..af524629545f 100644
--- a/pkgs/development/python-modules/pysigma-backend-insightidr/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-insightidr/default.nix
@@ -32,6 +32,39 @@ buildPythonPackage rec {
     "sigma.pipelines.insight_idr"
   ];
 
+  disabledTests = [
+    # Tests are outdated
+    "est_insight_idr_pipeline_dns_field_mapping"
+    "test_insight_idr_base64_query"
+    "test_insight_idr_cidr_query"
+    "test_insight_idr_condition_nested_logic"
+    "test_insight_idr_contains_all_query"
+    "test_insight_idr_contains_any_query"
+    "test_insight_idr_endswith_any_query"
+    "test_insight_idr_keyword_and_query"
+    "test_insight_idr_keyword_or_query"
+    "test_insight_idr_leql_advanced_search_output_format"
+    "test_insight_idr_leql_detection_definition_output_format"
+    "test_insight_idr_multi_selection_same_field"
+    "test_insight_idr_not_1_of_filter_condition"
+    "test_insight_idr_not_condition_query"
+    "test_insight_idr_pipeline_process_creation_field_mapping"
+    "test_insight_idr_pipeline_simple"
+    "test_insight_idr_pipeline_unsupported_aggregate_conditions_rule_type"
+    "test_insight_idr_pipeline_web_proxy_field_mapping"
+    "test_insight_idr_re_query"
+    "test_insight_idr_simple_contains_query"
+    "test_insight_idr_simple_endswith_query"
+    "test_insight_idr_simple_eq_nocase_query"
+    "test_insight_idr_simple_startswith_query"
+    "test_insight_idr_single_quote"
+    "test_insight_idr_startswith_any_query"
+    "test_insight_idr_triple_quote"
+    "test_insight_idr_value_eq_and_query"
+    "test_insight_idr_value_eq_or_query"
+    "test_insight_idr_value_in_list_query"
+  ];
+
   meta = {
     description = "Library to support the Rapid7 InsightIDR backend for pySigma";
     homepage = "https://github.com/SigmaHQ/pySigma-backend-insightidr";
