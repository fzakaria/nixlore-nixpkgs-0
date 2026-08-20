From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pytenable: drop obsolete disabledTests entries
Date: Thu, 20 Aug 2026 00:02:37 +0000
Message-ID: <554529.patch.a5914e721a05@nixpkgs.nixlore.dev>
In-Reply-To: <554529@nixpkgs.nixlore.dev>
References: <554529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554529/commits/a5914e721a05edc7bc50809625097813d253469a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The four test_uploads_docker_push_* names match nothing in 26.6.1; the uploads tests they referred to now
live only under tests/io/, which disabledTestPaths already excludes.

The six graphql entries were disabled for tenable/pyTenable#953, the gql 4.0.0 GraphQLRequest change.
Upstream closed that issue on 2025-10-23 and 26.6.1 carries the fix, so test_construct_query_str,
test_construct_query_stored_file and the four test_iterator_* cases pass against gql 4.0.0.

Validation: nix-build -A python3Packages.pytenable (1343 passed, 14 skipped, 3 deselected, was 1336
passed with 10 deselected)
---
 .../development/python-modules/pytenable/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index b0a94549f3a7..6bc46f1002c9 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -77,22 +77,10 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # Disable tests that requires a Docker container
-    "test_uploads_docker_push_name_typeerror"
-    "test_uploads_docker_push_tag_typeerror"
-    "test_uploads_docker_push_cs_name_typeerror"
-    "test_uploads_docker_push_cs_tag_typeerror"
     # Test requires network access
     "test_assets_list_vcr"
     "test_events_list_vcr"
     "test_session_ssl_error"
-    # https://github.com/tenable/pyTenable/issues/953
-    "test_construct_query_str"
-    "test_construct_query_stored_file"
-    "test_iterator_empty_page"
-    "test_iterator_max_page_term"
-    "test_iterator_pagination"
-    "test_iterator_total_term"
   ];
 
   pythonImportsCheck = [ "tenable" ];
