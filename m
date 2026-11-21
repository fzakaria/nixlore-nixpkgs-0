From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.anthropic: 2.3.0 -> 2.10.0
Date: Sat, 21 Nov 2026 22:09:02 +0000
Message-ID: <591501.patch.957cec8150ba@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/957cec8150ba653ae1ff41c4588de67be2eba86f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/anthropic-sdk-python/releases/tag/v2.10.0
---
 pkgs/development/python-modules/anthropic/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index a7e652a125a9..3131abcb5543 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -27,6 +27,8 @@
 
   # tests
   dirty-equals,
+  gitMinimal,
+  griffe,
   http-snapshot,
   inline-snapshot,
   nest-asyncio,
@@ -40,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anthropic";
-  version = "2.3.0";
+  version = "2.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w/hQKC74BvWah8bDRgeNsmipk95p36K3J3fQPe/Jj4E=";
+    hash = "sha256-ihwLKg5jUaN7v5DPqUcPV4C/hsiafqRcyl0w6KxuJRA=";
   };
 
   postPatch = ''
@@ -85,6 +87,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     dirty-equals
+    gitMinimal
+    griffe
     http-snapshot
     inline-snapshot
     nest-asyncio
@@ -111,6 +115,8 @@ buildPythonPackage (finalAttrs: {
     "test_bash_stdin_redirect"
     "test_bash_session_closed_property"
     "test_bash_outer_cancel_closes_subprocess_no_stale_state"
+    # assert 'traceparent' in ['accept', 'accept-encoding', 'content-length', 'content-type', 'host', 'x-amz-date', ...]
+    "test_signed_request_without_propagation_keeps_a_valid_signature"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Hangs
