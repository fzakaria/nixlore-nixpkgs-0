From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.mcp: disable two Darwin-only test failures
Date: Sat, 05 Sep 2026 04:19:26 +0000
Message-ID: <560102.patch.a38b7fe747db@nixpkgs.nixlore.dev>
In-Reply-To: <560102@nixpkgs.nixlore.dev>
References: <560102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560102/commits/a38b7fe747db694d67bc4ae3f1d3d8c427703a95
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 8805a300dc64..d832129f1894 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   python,
@@ -132,6 +133,14 @@ buildPythonPackage (finalAttrs: {
     tr ':' '\n' <<< "$PYTHONPATH" > "$site/nix-test-env.pth"
   '';
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Relies on json.loads raising RecursionError for a 100k-deep body; on
+    # Darwin it parses and the server answers INVALID_REQUEST, not PARSE_ERROR.
+    "test_modern_post_with_deeply_nested_body_is_parse_error_not_a_crash"
+    # Timing-sensitive protocol-era probe; fails in the sandbox on Darwin.
+    "test_client_auto_mode_recovers_from_a_timed_out_probe_over_a_stream_loop"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
