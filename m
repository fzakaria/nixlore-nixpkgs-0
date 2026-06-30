From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 322 -> 323
Date: Tue, 30 Jun 2026 21:19:27 +0000
Message-ID: <537186.patch.317071b55326@nixpkgs.nixlore.dev>
In-Reply-To: <537186@nixpkgs.nixlore.dev>
References: <537186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537186/commits/317071b55326320d38859db8ee8fa25f2e9c5d68
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://diffoscope.org/news/diffoscope-323-released/
---
 .../fix-tests-with-zipdetails-4.006.patch     | 97 -------------------
 pkgs/by-name/di/diffoscope/package.nix        |  8 +-
 .../remove-flags-from-ocaml-diff.patch        | 27 ------
 3 files changed, 2 insertions(+), 130 deletions(-)
 delete mode 100644 pkgs/by-name/di/diffoscope/fix-tests-with-zipdetails-4.006.patch
 delete mode 100644 pkgs/by-name/di/diffoscope/remove-flags-from-ocaml-diff.patch

diff --git a/pkgs/by-name/di/diffoscope/fix-tests-with-zipdetails-4.006.patch b/pkgs/by-name/di/diffoscope/fix-tests-with-zipdetails-4.006.patch
deleted file mode 100644
index 04593b366e76..000000000000
--- a/pkgs/by-name/di/diffoscope/fix-tests-with-zipdetails-4.006.patch
+++ /dev/null
@@ -1,97 +0,0 @@
-From fade8d04bfdbf473f3930feba7183957372e7fa7 Mon Sep 17 00:00:00 2001
-From: Michael Daniels <mdaniels5757@gmail.com>
-Date: Sun, 28 Jun 2026 16:20:43 -0400
-Subject: [PATCH] fix tests with zipdetails 4.006
-
----
- tests/comparators/test_zip.py            |  3 ++-
- tests/data/zip2_zipdetails_expected_diff |  2 +-
- tests/data/zip_zipdetails_expected_diff  | 10 +++++-----
- 3 files changed, 8 insertions(+), 7 deletions(-)
-
-diff --git a/tests/comparators/test_zip.py b/tests/comparators/test_zip.py
-index 75ec38be..ecff1930 100644
---- a/tests/comparators/test_zip.py
-+++ b/tests/comparators/test_zip.py
-@@ -81,7 +81,7 @@ def differences2(zip1, zip3):
- 
- 
- @skip_unless_tools_exist("zipinfo", "zipdetails")
--@skip_unless_tool_is_at_least("zipdetails", zipdetails_version, "4.004")
-+@skip_unless_tool_is_at_least("zipdetails", zipdetails_version, "4.006")
- @skip_unless_tool_is_at_least("perl", io_compress_zip_version, "2.212")
- def test_metadata(differences):
-     assert_diff(differences[0], "zip_zipinfo_expected_diff")
-@@ -96,6 +96,7 @@ def test_compressed_files(differences):
- 
- 
- @skip_unless_tools_exist("zipinfo", "bsdtar", "zipdetails")
-+@skip_unless_tool_is_at_least("zipdetails", zipdetails_version, "4.006")
- @skip_unless_tool_is_at_least("perl", io_compress_zip_version, "2.212")
- def test_extra_fields(differences2):
-     assert_diff(differences2[0], "zip_bsdtar_expected_diff")
-diff --git a/tests/data/zip2_zipdetails_expected_diff b/tests/data/zip2_zipdetails_expected_diff
-index 291dca88..281cf6c5 100644
---- a/tests/data/zip2_zipdetails_expected_diff
-+++ b/tests/data/zip2_zipdetails_expected_diff
-@@ -5,7 +5,7 @@
-  #
-  0064 Extra ID #1           5455 (21589) 'Extended Timestamp [UT]'
-  0066   Length              0009 (9)
-- 0068   Flags               03 (3) 'Modification Access'
-+ 0068   Flags               03 (3) 'Modification & Access'
- -0069   Modification Time   558AB455 (1435153493) 'Wed Jun 24 13:44:53 2015'
- -006D   Access Time         558AB45F (1435153503) 'Wed Jun 24 13:45:03 2015'
- +0069   Modification Time   41414141 (1094795585) 'Fri Sep 10 05:53:05 2004'
-diff --git a/tests/data/zip_zipdetails_expected_diff b/tests/data/zip_zipdetails_expected_diff
-index 978c2583..50df2696 100644
---- a/tests/data/zip_zipdetails_expected_diff
-+++ b/tests/data/zip_zipdetails_expected_diff
-@@ -23,7 +23,7 @@
-  #
-  0064 Extra ID #1           5455 (21589) 'Extended Timestamp [UT]'
-  0066   Length              0009 (9)
-- 0068   Flags               03 (3) 'Modification Access'
-+ 0068   Flags               03 (3) 'Modification & Access'
- -0069   Modification Time   558AB455 (1435153493) 'Wed Jun 24 13:44:53 2015'
- +0069   Modification Time   558AB474 (1435153524) 'Wed Jun 24 13:45:24 2015'
-  006D   Access Time         558AB45F (1435153503) 'Wed Jun 24 13:45:03 2015'
-@@ -85,7 +85,7 @@
-  #
- -01BF Extra ID #1           5455 (21589) 'Extended Timestamp [UT]'
- -01C1   Length              0005 (5)
---01C3   Flags               03 (3) 'Modification Access'
-+-01C3   Flags               03 (3) 'Modification & Access'
- -01C4   Modification Time   558AB455 (1435153493) 'Wed Jun 24 13:44:53 2015'
- -01C8 Extra ID #2           7875 (30837) 'Unix Extra type 3 [ux]'
- -01CA   Length              000B (11)
-@@ -96,7 +96,7 @@
- -01D3   GID                 000003E8 (1000)
- +024E Extra ID #1           5455 (21589) 'Extended Timestamp [UT]'
- +0250   Length              0005 (5)
--+0252   Flags               03 (3) 'Modification Access'
-++0252   Flags               03 (3) 'Modification & Access'
- +0253   Modification Time   558AB455 (1435153493) 'Wed Jun 24 13:44:53 2015'
- +0257 Extra ID #2           7875 (30837) 'Unix Extra type 3 [ux]'
- +0259   Length              000B (11)
-@@ -163,7 +163,7 @@
-  #
- -020D Extra ID #1           5455 (21589) 'Extended Timestamp [UT]'
- -020F   Length              0005 (5)
---0211   Flags               03 (3) 'Modification Access'
-+-0211   Flags               03 (3) 'Modification & Access'
- -0212   Modification Time   558AB455 (1435153493) 'Wed Jun 24 13:44:53 2015'
- -0216 Extra ID #2           7875 (30837) 'Unix Extra type 3 [ux]'
- -0218   Length              000B (11)
-@@ -174,7 +174,7 @@
- -0221   GID                 000003E8 (1000)
- +029C Extra ID #1           5455 (21589) 'Extended Timestamp [UT]'
- +029E   Length              0005 (5)
--+02A0   Flags               03 (3) 'Modification Access'
-++02A0   Flags               03 (3) 'Modification & Access'
- +02A1   Modification Time   558AB474 (1435153524) 'Wed Jun 24 13:45:24 2015'
- +02A5 Extra ID #2           7875 (30837) 'Unix Extra type 3 [ux]'
- +02A7   Length              000B (11)
--- 
-2.54.0
-
diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index dc5169673518..5898aba19644 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -109,12 +109,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "322";
+  version = "323";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-dina2JdbLL/jfo4eMuUo62KggST95w0b7oonY86zjgk=";
+    hash = "sha256-TFSeCS7D2D496rUrosYAWP4kHsu6x386c8AJ5c4aKYs=";
   };
 
   outputs = [
@@ -124,10 +124,6 @@ python.pkgs.buildPythonApplication rec {
 
   patches = [
     ./ignore_links.patch
-    # Remove flags output from an OCaml test's diff, as it's Debian-specific
-    ./remove-flags-from-ocaml-diff.patch
-    # https://salsa.debian.org/reproducible-builds/diffoscope/-/merge_requests/166
-    ./fix-tests-with-zipdetails-4.006.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/di/diffoscope/remove-flags-from-ocaml-diff.patch b/pkgs/by-name/di/diffoscope/remove-flags-from-ocaml-diff.patch
deleted file mode 100644
index 61138d263c6e..000000000000
--- a/pkgs/by-name/di/diffoscope/remove-flags-from-ocaml-diff.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 18cf9ab675691c7173a9b7fafd6d521c3ea75862 Mon Sep 17 00:00:00 2001
-From: Michael Daniels <mdaniels5757@gmail.com>
-Date: Sat, 20 Jun 2026 11:42:29 -0400
-Subject: [PATCH] tests/data/ocaml_expected_diff: remove flags from diff
-
-This output comes from a Debian-specific OCaml patch, see
-https://salsa.debian.org/ocaml-team/ocaml/-/blob/archive/debian/5.4.1-1/debian/patches/Print-.cmi-flags-in-objinfo.patch
----
- tests/data/ocaml_expected_diff | 3 +--
- 1 file changed, 1 insertion(+), 2 deletions(-)
-
-diff --git a/tests/data/ocaml_expected_diff b/tests/data/ocaml_expected_diff
-index 79631882..a48de841 100644
---- a/tests/data/ocaml_expected_diff
-+++ b/tests/data/ocaml_expected_diff
-@@ -1,7 +1,6 @@
--@@ -1,6 +1,6 @@
-+@@ -1,5 +1,5 @@
- -Unit name: Test1
- +Unit name: Test2
-- Flags: [ Alerts _ ]
-  Interfaces imported:
- -	351c2dc2fb4a56dac258b47c26262db6	Test1
- +	ac02205dc900024a67ede9f394c59d72	Test2
--- 
-2.54.0
-
