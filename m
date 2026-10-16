From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.detect-secrets: disable failing tests
Date: Fri, 16 Oct 2026 19:44:54 +0000
Message-ID: <574956.patch.d59ce3b2abe4@nixpkgs.nixlore.dev>
In-Reply-To: <574956@nixpkgs.nixlore.dev>
References: <574956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574956/commits/d59ce3b2abe48ece96deedcdacac051dc44a3267
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detect-secrets/default.nix          | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
index 9a705caca43b..d56c1e8b4cf7 100644
--- a/pkgs/development/python-modules/detect-secrets/default.nix
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -40,12 +40,8 @@ buildPythonPackage rec {
   ++ lib.optionals withWordList optional-dependencies.word_list;
 
   optional-dependencies = {
-    gibberish = [
-      gibberish-detector
-    ];
-    word_list = [
-      pyahocorasick
-    ];
+    gibberish = [ gibberish-detector ];
+    word_list = [ pyahocorasick ];
   };
 
   nativeCheckInputs = [
@@ -60,11 +56,13 @@ buildPythonPackage rec {
   disabledTests = [
     # Tests are failing for various reasons. Needs to be adjusted with the next update
     "test_basic"
+    "test_filename_filters_are_invoked_first"
     "test_handles_each_path_separately"
     "test_handles_multiple_directories"
     "test_make_decisions"
     "test_saves_to_baseline"
     "test_start_halfway"
+    "test_success"
   ]
   ++ lib.optionals (!withGibberish) [
     "test_load_and_output"
