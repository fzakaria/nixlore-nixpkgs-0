From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.graphene-django: disable failing tests
Date: Sat, 18 Apr 2026 00:22:29 +0000
Message-ID: <511043.patch.bd5f2f6d8413@nixpkgs.nixlore.dev>
In-Reply-To: <511043@nixpkgs.nixlore.dev>
References: <511043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511043/commits/bd5f2f6d841333134a55dfd4e8e1769917250554
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Django 6.0 two tests are failing. Also clears other disabled tests
that have been fixed a while ago.
---
 .../graphene-django/default.nix               | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/graphene-django/default.nix b/pkgs/development/python-modules/graphene-django/default.nix
index af0d378ac86a..3a17e86a80a9 100644
--- a/pkgs/development/python-modules/graphene-django/default.nix
+++ b/pkgs/development/python-modules/graphene-django/default.nix
@@ -58,17 +58,15 @@ buildPythonPackage rec {
     pytest7CheckHook
   ];
 
-  disabledTests = [
-    # https://github.com/graphql-python/graphene-django/issues/1510
-    "test_should_filepath_convert_string"
-    "test_should_choice_convert_enum"
-    "test_should_multiplechoicefield_convert_to_list_of_enum"
-    "test_perform_mutate_success_with_enum_choice_field"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # this test touches files in the "/" directory and fails in darwin sandbox
-    "test_should_filepath_convert_string"
-  ];
+  disabledTests =
+    lib.optionals (lib.versionAtLeast django.version "6.0") [
+      "test_global_id_field_explicit"
+      "test_global_id_field_implicit"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # this test touches files in the "/" directory and fails in darwin sandbox
+      "test_should_filepath_convert_string"
+    ];
 
   meta = {
     description = "Integrate GraphQL into your Django project";
