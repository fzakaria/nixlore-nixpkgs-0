From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] cargo-geiger: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:39 +0000
Message-ID: <472429.patch.6d3faa58d5f4@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/6d3faa58d5f41f1d51226aaec2e84b2da6a96ca9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-geiger/package.nix | 26 ++++++++++++------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
index adb07a71445a..62b5a3b23da4 100644
--- a/pkgs/by-name/ca/cargo-geiger/package.nix
+++ b/pkgs/by-name/ca/cargo-geiger/package.nix
@@ -53,21 +53,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # skip tests with networking or other failures
   checkFlags = [
     # panics
-    "--skip serialize_test2_quick_report"
-    "--skip serialize_test3_quick_report"
-    "--skip serialize_test6_quick_report"
-    "--skip serialize_test2_report"
-    "--skip serialize_test3_report"
-    "--skip serialize_test6_report"
+    "--skip=serialize_test2_quick_report"
+    "--skip=serialize_test3_quick_report"
+    "--skip=serialize_test6_quick_report"
+    "--skip=serialize_test2_report"
+    "--skip=serialize_test3_report"
+    "--skip=serialize_test6_report"
     # requires networking
-    "--skip test_package::case_2"
-    "--skip test_package::case_3"
-    "--skip test_package::case_6"
-    "--skip test_package::case_9"
+    "--skip=test_package::case_2"
+    "--skip=test_package::case_3"
+    "--skip=test_package::case_6"
+    "--skip=test_package::case_9"
     # panics, snapshot assertions fails
-    "--skip test_package_update_readme::case_2"
-    "--skip test_package_update_readme::case_3"
-    "--skip test_package_update_readme::case_5"
+    "--skip=test_package_update_readme::case_2"
+    "--skip=test_package_update_readme::case_3"
+    "--skip=test_package_update_readme::case_5"
   ];
 
   passthru.tests.version = testers.testVersion {
