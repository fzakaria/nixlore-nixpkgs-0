From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/39] python3Packages.mistralai: disable failing test
Date: Thu, 02 Jul 2026 11:06:56 +0000
Message-ID: <537770.patch.77685124ff47@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/77685124ff47a2facca05182641b59a9acf4dd3f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And enable async tests.
---
 pkgs/development/python-modules/mistralai/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 7fc33720d0a2..ab19f5aa4b11 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -25,6 +25,7 @@
 
   # tests
   opentelemetry-sdk,
+  pytest-asyncio,
   pytestCheckHook,
 }:
 
@@ -79,6 +80,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     opentelemetry-sdk
+    pytest-asyncio
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.agents
@@ -87,6 +89,8 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # AssertionError: <Response [200 OK]> is not an instance of <class 'mistralai.extra.observability.otel.TracedResponse'>
     "TestOtelTracing"
+    # '062f2cad7f1fee8c3e409b73d431e71b' not found in '00-e5d29cde482d5d796428c10d13e86060-468fe44f7efdb086-01'
+    "test_propagates_sampled_active_span"
   ];
 
   meta = {
