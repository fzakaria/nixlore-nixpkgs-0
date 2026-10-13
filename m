From: "Johanderson Mogollon" <johander1822@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiosonic: 0.31.1 -> 1.4.1
Date: Tue, 13 Oct 2026 14:44:41 +0000
Message-ID: <573620.patch.a0ef27de768c@nixpkgs.nixlore.dev>
In-Reply-To: <573620@nixpkgs.nixlore.dev>
References: <573620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573620/commits/a0ef27de768c958ead3b27053f40a20bbdcf1c91
X-GitHub-Login: sonic182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sonic182/aiosonic/blob/1.4.1/CHANGELOG.md

The test suite moved from pytest-aiohttp to pytest-asyncio.
Also add sonic182 to maintainers.
---
 .../python-modules/aiosonic/default.nix       | 95 ++++---------------
 1 file changed, 20 insertions(+), 75 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
index 8a558ee1fac2..0d9540851032 100644
--- a/pkgs/development/python-modules/aiosonic/default.nix
+++ b/pkgs/development/python-modules/aiosonic/default.nix
@@ -1,26 +1,23 @@
 {
   lib,
-  stdenv,
-  aiohttp,
+  aiodns,
   buildPythonPackage,
   charset-normalizer,
   fetchFromGitHub,
   h2,
-  httpx,
   onecache,
   pkgs,
   poetry-core,
-  pytest-aiohttp,
+  pytest-asyncio,
   pytest-cov-stub,
   pytest-mock,
+  pytest-timeout,
   pytestCheckHook,
-  requests,
-  uvicorn,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosonic";
-  version = "0.31.1";
+  version = "1.4.1";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -29,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "sonic182";
     repo = "aiosonic";
     tag = finalAttrs.version;
-    hash = "sha256-f0MSUGdwq0If4LrZmMqYmdyycfTKroCfkkkX/l0v8QM=";
+    hash = "sha256-K1FgfQ1yKAAE9EZIqb1cAL/7P6bl37IJlblaG50FKzY=";
   };
 
   build-system = [ poetry-core ];
@@ -41,82 +38,27 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    aiohttp
-    httpx
+    aiodns
     pkgs.nodejs
-    pytest-aiohttp
+    pytest-asyncio
     pytest-cov-stub
     pytest-mock
+    pytest-timeout
     pytestCheckHook
-    requests
-    uvicorn
   ];
 
   pythonImportsCheck = [ "aiosonic" ];
 
-  disabledTests =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      # Tests require network access
-      "test_close_connection"
-      "test_close_old_keeped_conn"
-      "test_connect_timeout"
-      "test_delete_2"
-      "test_delete"
-      "test_get_body_deflate"
-      "test_get_body_gzip"
-      "test_get_chunked_response_and_not_read_it"
-      "test_get_chunked_response"
-      "test_get_http2"
-      "test_get_image_chunked"
-      "test_get_image"
-      "test_get_keepalive"
-      "test_get_python"
-      "test_get_redirect"
-      "test_get_with_cookies"
-      "test_get_with_params_in_url"
-      "test_get_with_params_tuple"
-      "test_get_with_params"
-      "test_h2_client_level_flag"
-      "test_h2_connection_reused_across_requests"
-      "test_h2_custom_ssl_ctx_gets_alpn"
-      "test_h2_verify_false_applies_to_h2_ssl_context"
-      "test_h2_with_explicit_http2_flag"
-      "test_keep_alive_cyclic_pool"
-      "test_keep_alive_smart_pool"
-      "test_max_conn_idle_ms"
-      "test_max_redirects"
-      "test_method_lower"
-      "test_multipart_backward_compatibility"
-      "test_pool_acquire_timeout"
-      "test_post_chunked"
-      "test_post_form_urlencoded"
-      "test_post_http2"
-      "test_post_json"
-      "test_post_multipart_with_class"
-      "test_post_multipart_with_metadata"
-      "test_post_multipart_with_multipartfile_class"
-      "test_post_multipart_with_multipartfile_path"
-      "test_post_multipart"
-      "test_post_tuple_form_urlencoded"
-      "test_put_patch"
-      "test_read_chunks_by_text_method"
-      "test_read_timeout"
-      "test_stream_request_body_h2"
-      "test_simple_get"
-      "test_timeouts_overriden"
-      "test_wrapper_delete_http_serv"
-      "test_wrapper_get_http_serv"
-      # Tests can't trigger server
-      "test_ws"
-      # Test requires proxy
-      "test_proxy_request"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # "FAILED tests/test_proxy.py::test_proxy_request - Exception: port 8865 never got active"
-      "test_proxy_request"
-    ];
+  disabledTests = [
+    # need a proxy-py server, which does not start in the sandbox
+    "test_proxy_request"
+    "test_proxy_url_credentials"
+    "test_trust_env_proxy"
+  ];
 
   disabledTestPaths = [
+    # needs the ws npm package
+    "tests/test_aiosonic_ws.py"
     # tests hang
     "tests/test_sse.py"
   ];
@@ -126,6 +68,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/sonic182/aiosonic";
     changelog = "https://github.com/sonic182/aiosonic/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ geraldog ];
+    maintainers = with lib.maintainers; [
+      geraldog
+      sonic182
+    ];
   };
 })
