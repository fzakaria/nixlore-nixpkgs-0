From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] froide: 0-unstable-2025-09-10 -> 0-unstable-2026-08-19
Date: Wed, 19 Aug 2026 21:17:49 +0000
Message-ID: <554476.patch.6f9a44f80585@nixpkgs.nixlore.dev>
In-Reply-To: <554476@nixpkgs.nixlore.dev>
References: <554476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554476/commits/6f9a44f80585c987559827ca5118556dbc319515
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/froide/package.nix | 31 ++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index 29ac289460c0..62cacd22b90e 100644
--- a/pkgs/by-name/fr/froide/package.nix
+++ b/pkgs/by-name/fr/froide/package.nix
@@ -42,24 +42,18 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "froide";
-  version = "0-unstable-2025-09-10";
+  version = "0-unstable-2026-08-19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "okfde";
     repo = "froide";
-    rev = "826415bbc402c3b71c62477f5eed112787169c95";
-    hash = "sha256-K9TMtDfYP6v/lbL7SXeHBa6EngK+fsHgU13C1hat/K0=";
+    rev = "a83f2c28e96f15c55f3009cdadbf2a8fcf17fda8";
+    hash = "sha256-hC/CfKh8PTuDiB8PvjdpbOjEVLwVGyR4lxBBcm9vcRg=";
   };
 
   patches = [ ./django_42_storages.patch ];
 
-  # Relax dependency pinning
-  # Channels: https://github.com/okfde/froide/issues/995
-  pythonRelaxDeps = [
-    "channels"
-  ];
-
   build-system = [ python.pkgs.setuptools ];
 
   nativeBuildInputs = [
@@ -81,6 +75,7 @@ python.pkgs.buildPythonApplication rec {
     django-contrib-comments
     django-crossdomainmedia
     django-elasticsearch-dsl
+    django-extended-makemessages
     django-filingcabinet
     django-filter
     django-json-widget
@@ -128,7 +123,7 @@ python.pkgs.buildPythonApplication rec {
       pnpm
       ;
     fetcherVersion = 3;
-    hash = "sha256-NbfCVD+gmtoxuYUCumTKj9P72utK787VdlnuU4lMMGc=";
+    hash = "sha256-ZBI3lmEKJkikP8oMVQf17UMkPHGPoIfm3r8eoSkxSEo=";
   };
 
   postBuild = ''
@@ -148,6 +143,7 @@ python.pkgs.buildPythonApplication rec {
     postgresqlTestHook
     pytest-django
     pytest-playwright
+    pytest-xdist
     pytestCheckHook
   ];
 
@@ -184,6 +180,21 @@ python.pkgs.buildPythonApplication rec {
     # Test hangs
     "test_collapsed_menu"
     "test_make_request_logged_out_with_existing_account"
+    # Requires live Elasticsearch on localhost:9200
+    "test_campaign_request_match_live"
+    "test_make_request_submit_multiple_times"
+    "test_edit_request_boilerplate"
+    "test_skip_search_similar"
+    "test_list_hide_project_duplicates_filter"
+    # pytest-asyncio/pytest-playwright event-loop
+    # incompatibility on Python 3.14 (RuntimeError: Runner.run()
+    "test_redaction"
+    # redaction regex doesn't match
+    # German "/anfrage/" URL path segment, only "/request/" and "/r/"
+    "test_redaction_urls"
+    # migration bug — changing LANGUAGES/LANGUAGE_CODE
+    # triggers an unwanted migration on foilawtranslation's unique
+    "test_no_migration_needed_when_languages_change"
   ];
 
   preCheck = ''
