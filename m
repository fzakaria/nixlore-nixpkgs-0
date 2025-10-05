From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.kantoku: disable tests that fail on Darwin
Date: Sun, 05 Oct 2025 20:05:20 +0000
Message-ID: <448944.patch.235266fc0402@nixpkgs.nixlore.dev>
In-Reply-To: <448944@nixpkgs.nixlore.dev>
References: <448944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448944/commits/235266fc0402c946f239f69a4a2313d689727d4c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kantoku/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/kantoku/default.nix b/pkgs/development/python-modules/kantoku/default.nix
index 08d5c6c0f626..4ec5726a2341 100644
--- a/pkgs/development/python-modules/kantoku/default.nix
+++ b/pkgs/development/python-modules/kantoku/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   flit-core,
@@ -46,8 +47,15 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError
     "test_streams"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Assertion error when test_socketstats hits a permission error
+    "test_resource_watcher_max_mem"
+    "test_resource_watcher_max_mem_abs"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "A Process & Socket Manager built with zmq";
     homepage = "https://github.com/bentoml/kantoku";
