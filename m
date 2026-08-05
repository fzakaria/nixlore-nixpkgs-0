From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python314Packages.python-glanceclient: clean up failing tests
Date: Wed, 05 Aug 2026 14:08:17 +0000
Message-ID: <549548.patch.29bec655406b@nixpkgs.nixlore.dev>
In-Reply-To: <549548@nixpkgs.nixlore.dev>
References: <549548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549548/commits/29bec655406bc627e3f8b2bc098ef8ca86147fd8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-glanceclient/default.nix           | 21 ++++---------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
index a6035fd9b3ee..1090b0dabd55 100644
--- a/pkgs/development/python-modules/python-glanceclient/default.nix
+++ b/pkgs/development/python-modules/python-glanceclient/default.nix
@@ -26,23 +26,10 @@ let
 
   disabledTests = [
     # Skip tests which require networking.
-    "test_http_chunked_response"
-    "test_v1_download_has_no_stray_output_to_stdout"
-    "test_v2_requests_valid_cert_verification"
-    "test_download_has_no_stray_output_to_stdout"
-    "test_v1_requests_cert_verification_no_compression"
-    "test_v1_requests_cert_verification"
-    "test_v2_download_has_no_stray_output_to_stdout"
-    "test_v2_requests_bad_ca"
-    "test_v2_requests_bad_cert"
-    "test_v2_requests_cert_verification_no_compression"
-    "test_v2_requests_cert_verification"
-    "test_v2_requests_valid_cert_no_key"
-    "test_v2_requests_valid_cert_verification_no_compression"
-    "test_log_request_id_once"
-    # asserts exact amount of mock calls
-    "test_cache_schemas_gets_when_forced"
-    "test_cache_schemas_gets_when_not_exists"
+    "glanceclient.tests.unit.test_http.TestClient.test_http_chunked_response"
+    "glanceclient.tests.unit.test_http.TestClient.test_log_request_id_once"
+    "glanceclient.tests.unit.test_http.TestClient.test_log_request_id_once"
+    ''glanceclient\.tests\.unit\.test_ssl\.TestHTTPSVerifyCert\..*''
   ];
 in
 buildPythonPackage {
