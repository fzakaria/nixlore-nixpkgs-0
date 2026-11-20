From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icloudpd: 1.32.3 -> 1.34.0
Date: Fri, 20 Nov 2026 22:30:21 +0000
Message-ID: <591045.patch.1c1b016f3cd9@nixpkgs.nixlore.dev>
In-Reply-To: <591045@nixpkgs.nixlore.dev>
References: <591045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591045/commits/1c1b016f3cd931aae95415137bab54d10f506f24
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream changelogs:

- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.33.0
- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.33.1
- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.34.0

done:

- update to python314
- remove redundant wheel from dependencies, `pyproject = true;` should
  take care of that already
- add new dependencies tzdata, fido2
- remove dependencies unused since August 2025
  - click: https://github.com/icloud-photos-downloader/icloud_photos_downloader/commit/19f6925ab3c53698f2a94a0c1bf8328318f2d645
  - six: https://github.com/icloud-photos-downloader/icloud_photos_downloader/commit/b93c1440bcabee487272be757de68ee0da8e1c26
  - python-dateutil: https://github.com/icloud-photos-downloader/icloud_photos_downloader/commit/c0323ac91fff42dc47a6687b309450924760cf32
- re-enabled all tests because things build just fine
- updated pyproject substitutions for wheel/setuptools
---
 pkgs/by-name/ic/icloudpd/package.nix | 51 ++++++----------------------
 1 file changed, 11 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index ed2b454f607e..a5b9a42947ca 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -1,50 +1,48 @@
 {
   lib,
-  python313Packages,
+  python314Packages,
   fetchFromGitHub,
   nix-update-script,
   testers,
   icloudpd,
 }:
 
-python313Packages.buildPythonApplication (finalAttrs: {
+python314Packages.buildPythonApplication (finalAttrs: {
   pname = "icloudpd";
-  version = "1.32.3";
+  version = "1.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "icloud-photos-downloader";
     repo = "icloud_photos_downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u7fG/rPNzeru+DU84G/77BqrLHONz8yEg18xG3gsP70=";
+    hash = "sha256-wMexR4222bsmZH058uyKngYCORAfgpzU6xBB5i/1FDU=";
   };
 
   pythonRelaxDeps = true;
 
-  dependencies = with python313Packages; [
+  dependencies = with python314Packages; [
     certifi
-    click
     flask
     keyring
     keyrings-alt
     piexif
-    python-dateutil
     pytz
     requests
     schema
-    six
     srp
     tqdm
     typing-extensions
     tzlocal
     urllib3
     waitress
-    wheel
+    tzdata
+    fido2
   ];
 
-  build-system = with python313Packages; [ setuptools ];
+  build-system = with python314Packages; [ setuptools ];
 
-  nativeCheckInputs = with python313Packages; [
+  nativeCheckInputs = with python314Packages; [
     freezegun
     mock
     pytest-timeout
@@ -52,33 +50,6 @@ python313Packages.buildPythonApplication (finalAttrs: {
     vcrpy
   ];
 
-  disabledTests = [
-    # touches network
-    "test_autodelete_photos"
-    "test_download_autodelete_photos"
-    "test_retry_delete_after_download_session_error"
-    "test_retry_fail_delete_after_download_session_error"
-    "test_retry_delete_after_download_internal_error"
-    "test_autodelete_photos_dry_run"
-    "test_retry_fail_delete_after_download_internal_error"
-    "test_autodelete_invalid_creation_date"
-    "test_all_http_methods_covered"
-    "test_builtin_timeout_error_handling"
-    "test_connection_error_handling"
-    "test_new_connection_error_handling"
-    "test_normal_request"
-    "test_other_exceptions_pass_through"
-    "test_timeout_error_handling"
-    "test_response_to_har_entry_with_large_streaming_response"
-    "test_response_to_har_entry_with_real_json_response"
-    "test_response_to_har_entry_with_real_streaming_response"
-    "test_response_to_har_entry_with_real_text_response"
-    "test_streaming_vs_non_streaming_behavior"
-    # touches non-existing folders
-    "test_folder_structure_de_posix"
-    "test_missing_directory"
-  ];
-
   passthru = {
     updateScript = nix-update-script { };
     tests = testers.testVersion { package = icloudpd; };
@@ -86,8 +57,8 @@ python313Packages.buildPythonApplication (finalAttrs: {
 
   preBuild = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==80.9.0" "setuptools" \
-      --replace-fail "wheel==0.45.1" "wheel"
+      --replace-fail "setuptools==84.2.1" "setuptools" \
+      --replace-fail "wheel==0.48.0" "wheel"
 
     substituteInPlace src/foundation/__init__.py \
       --replace-fail "0.0.1" "${finalAttrs.version}"
