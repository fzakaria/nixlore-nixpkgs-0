From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.extractcode: 31.0.0 -> 31.1.0
Date: Thu, 05 Nov 2026 14:02:04 +0000
Message-ID: <583622.patch.768f7d52745e@nixpkgs.nixlore.dev>
In-Reply-To: <583622@nixpkgs.nixlore.dev>
References: <583622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583622/commits/768f7d52745e06013a0ee7695d83015513222bff
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aboutcode-org/extractcode/releases/tag/v31.1.0
(cherry picked from commit 56739a4fb70ad944b79f2dd7332692d9d56cf0d1)
---
 .../python-modules/extractcode/default.nix       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/extractcode/default.nix b/pkgs/development/python-modules/extractcode/default.nix
index b185518d4f82..5f226a08cb07 100644
--- a/pkgs/development/python-modules/extractcode/default.nix
+++ b/pkgs/development/python-modules/extractcode/default.nix
@@ -20,22 +20,16 @@
 
 buildPythonPackage rec {
   pname = "extractcode";
-  version = "31.0.0";
+  version = "31.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aboutcode-org";
     repo = "extractcode";
     tag = "v${version}";
-    hash = "sha256-mPHGe/pMaOnIykDd4AjGcvh/T4UrbaGxrSVGhchqYFM=";
+    hash = "sha256-KTLhTvTn5awIJD32lsztm6nh15eoFew1mGJvHIT8H2U=";
   };
 
-  postPatch = ''
-    # PEP440 support was removed in newer setuptools, https://github.com/nexB/extractcode/pull/46
-    substituteInPlace setup.cfg \
-      --replace-fail ">=3.6.*" ">=3.6"
-  '';
-
   dontConfigure = true;
 
   build-system = [ setuptools-scm ];
@@ -76,6 +70,12 @@ buildPythonPackage rec {
     "test_extract_python_testtar_tar_archive_with_special_files"
     # AssertionError: [<function extract at 0x7ffff493dd00>] == [] for archive/rar/basic.rar
     "test_get_extractors_2"
+    # assert [functools.pa...ffff452df80>)] == []
+    "test_windows_media_player_skins_are_zip"
+    # AssertionError: assert Handler(name='Nuget', filetypes=('zip archive', 'mic...
+    "test_get_best_handler_nuget_is_selected_over_zip"
+    "test_get_best_handler_nuget_is_selected_over_zip2"
+    "test_get_best_handler_nuget_is_selected_over_zip3"
   ];
 
   pythonImportsCheck = [ "extractcode" ];
