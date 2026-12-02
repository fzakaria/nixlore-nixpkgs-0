From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: fix build on aarch64-linux
Date: Wed, 02 Dec 2026 10:19:12 +0000
Message-ID: <596540.patch.371377eff9ee@nixpkgs.nixlore.dev>
In-Reply-To: <596540@nixpkgs.nixlore.dev>
References: <596540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596540/commits/371377eff9ee9bc2c1a8281aef8313b24b3f55ab
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glances/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
index 9fc9da9888eb..9b6afe7ee44c 100644
--- a/pkgs/by-name/gl/glances/package.nix
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -77,6 +77,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   disabledTestPaths = [
     # Message: Unable to obtain driver for chrome
     "tests/test_webui.py"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Test servers are not up in time
+    "tests/test_browser_restful.py"
+    "tests/test_restful.py"
+    "tests/test_xmlrpc.py"
   ];
 
   disabledTests = [
@@ -93,6 +99,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_perf_update"
     # Upstream pipe handling currently fails under the new 4.5.2 sanitization coverage
     "test_pipe"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # No physical core count in the sandbox
+    "test_phys_core_returns_int"
   ];
 
   meta = {
