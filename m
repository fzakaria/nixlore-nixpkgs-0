From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fritzconnection: fix tests on Darwin
Date: Mon, 03 Nov 2025 01:49:49 +0000
Message-ID: <457962.patch.b6421f07c093@nixpkgs.nixlore.dev>
In-Reply-To: <457962@nixpkgs.nixlore.dev>
References: <457962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457962/commits/b6421f07c093ce182505d05cc25b859de370c910
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fritzconnection/default.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index 3983f49256a2..6fd258a11013 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -41,6 +42,15 @@ buildPythonPackage rec {
     "fritzconnection/tests/test_functional.py"
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fails on macOS due race condition
+    # https://github.com/kbr/fritzconnection/issues/251
+    "test_terminate_thread_on_failed_reconnection"
+    "test_restart_failed_monitor"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Python module to communicate with the AVM Fritz!Box";
     homepage = "https://github.com/kbr/fritzconnection";
