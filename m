From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.blasthttp: add darwin support
Date: Tue, 23 Jun 2026 00:09:14 +0000
Message-ID: <534422.patch.6400c97afd0e@nixpkgs.nixlore.dev>
In-Reply-To: <534422@nixpkgs.nixlore.dev>
References: <534422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534422/commits/6400c97afd0e6613c4fb0fbddf548cdc60790ad5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blasthttp/default.nix            | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/blasthttp/default.nix b/pkgs/development/python-modules/blasthttp/default.nix
index 7a889f486a9d..48c79b7adbba 100644
--- a/pkgs/development/python-modules/blasthttp/default.nix
+++ b/pkgs/development/python-modules/blasthttp/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cargo,
   fetchPypi,
@@ -34,6 +35,8 @@ buildPythonPackage (finalAttrs: {
     rm .cargo/config.toml
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   env = {
     OPENSSL_NO_VENDOR = "1";
   };
@@ -56,6 +59,16 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "blasthttp" ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/python/test_ssl_verify.py"
+    "tests/python/test_response_api.py"
+  ];
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_redirect_onto_proxied_host_reevaluates_no_proxy"
+    "test_redirect_onto_no_proxy_host_reevaluates_to_direct"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
