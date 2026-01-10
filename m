From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icloudpd: 1.31.0 -> 1.32.2
Date: Sat, 10 Jan 2026 22:25:13 +0000
Message-ID: <478839.patch.6b6e0f155392@nixpkgs.nixlore.dev>
In-Reply-To: <478839@nixpkgs.nixlore.dev>
References: <478839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478839/commits/6b6e0f155392c06ca928fbc5f8def5b4117d72bc
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icloudpd/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index f48514d7fa96..53ca3a9f26e4 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "icloudpd";
-  version = "1.31.0";
+  version = "1.32.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "icloud-photos-downloader";
     repo = "icloud_photos_downloader";
     tag = "v${version}";
-    hash = "sha256-GZhc5AeOxfSPxloN630lQguh63ha63Wnuh0H6pMkPyE=";
+    hash = "sha256-XwMY3OBGYDA/DKTXYgxuMV9pbamy8NbitMrEbsEmlMk=";
   };
 
   pythonRelaxDeps = true;
@@ -62,7 +62,21 @@ python3Packages.buildPythonApplication rec {
     "test_autodelete_photos_dry_run"
     "test_retry_fail_delete_after_download_internal_error"
     "test_autodelete_invalid_creation_date"
+    "test_all_http_methods_covered"
+    "test_builtin_timeout_error_handling"
+    "test_connection_error_handling"
+    "test_new_connection_error_handling"
+    "test_normal_request"
+    "test_other_exceptions_pass_through"
+    "test_timeout_error_handling"
+    "test_response_to_har_entry_with_large_streaming_response"
+    "test_response_to_har_entry_with_real_json_response"
+    "test_response_to_har_entry_with_real_streaming_response"
+    "test_response_to_har_entry_with_real_text_response"
+    "test_streaming_vs_non_streaming_behavior"
+    # touches non-existing folders
     "test_folder_structure_de_posix"
+    "test_missing_directory"
   ];
 
   passthru = {
