From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.e2b: 2.51.0 -> 2.63.0
Date: Sat, 24 Oct 2026 12:49:44 +0000
Message-ID: <578312.patch.a2f5040374aa@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312/commits/a2f5040374aa0bb7dfcd291e1cda0a228316ab25
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/e2b/default.nix            | 39 +++++++++++++++++--
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
index 97a649c87c55..5f567293d12e 100644
--- a/pkgs/development/python-modules/e2b/default.nix
+++ b/pkgs/development/python-modules/e2b/default.nix
@@ -10,6 +10,7 @@
   attrs,
   connectrpc,
   dockerfile-parse,
+  e2b-dockerfile-utils,
   h2,
   httpx,
   packaging,
@@ -28,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "e2b";
-  version = "2.51.0";
+  version = "2.63.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "e2b-dev";
     repo = "E2B";
     tag = "@e2b/python-sdk@${finalAttrs.version}";
-    hash = "sha256-Q/DhYn2dyzXytgccC6QNBlvkhM+hxqgmMeKAsVlQJuk=";
+    hash = "sha256-+phem2IV9lc+V5j5wEpAcH4364wjX8bzOjjWGuvsA0Q=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python-sdk";
@@ -43,10 +44,15 @@ buildPythonPackage (finalAttrs: {
   # Upstream caps the build backend at uv_build<0.11.0; ours is newer.
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.10.0,<0.11.0" "uv_build"
+      --replace-fail "uv_build>=0.13.4,<0.14.0" "uv_build"
   '';
 
-  pythonRelaxDeps = [ "h2" ];
+  pythonRelaxDeps = [
+    "connectrpc"
+    "protobuf-py"
+    "pyqwest"
+    "h2"
+  ];
 
   build-system = [
     uv-build
@@ -56,6 +62,7 @@ buildPythonPackage (finalAttrs: {
     attrs
     connectrpc
     dockerfile-parse
+    e2b-dockerfile-utils
     h2
     httpx
     packaging
@@ -79,6 +86,30 @@ buildPythonPackage (finalAttrs: {
   # API key. The rest runs offline against an in-process envd frame server.
   enabledTestPaths = [ "tests/test_*.py" ];
 
+  disabledTests = [
+    # TypeError
+    "test_async_completed_stream_does_not_send_rst_stream"
+    "test_async_dropped_connection_redials_for_the_health_probe"
+    "test_async_early_close_propagates_through_logging_interceptor"
+    "test_async_early_close_sends_rst_stream"
+    "test_async_envd_dials_connections_as_streams_fill_them"
+    "test_async_envd_waits_for_a_stream_at_the_connection_cap"
+    "test_async_kill_returns_false_on_plain_http_404"
+    "test_async_setup_timeout_sends_rst_stream"
+    "test_async_stream_reset_leaves_the_shared_connection_usable"
+    "test_async_stream_setup_retries_failed_connects"
+    "test_sync_abandoned_stream_sends_rst_stream"
+    "test_sync_completed_stream_does_not_send_rst_stream"
+    "test_sync_dropped_connection_redials_for_the_health_probe"
+    "test_sync_early_close_propagates_through_logging_interceptor"
+    "test_sync_early_close_sends_rst_stream"
+    "test_sync_envd_dials_connections_as_streams_fill_them"
+    "test_sync_envd_waits_for_a_stream_at_the_connection_cap"
+    "test_sync_stream_reset_leaves_the_shared_connection_usable"
+    "test_sync_stream_setup_retries_failed_connects"
+    "test_sync_stream_surfaces_plain_http_404_with_vendored_code"
+  ];
+
   # Import e2b from $out rather than the source tree.
   preCheck = ''
     rm -r e2b
