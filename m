From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: Disable flaky tests for all platforms
Date: Tue, 18 Aug 2026 12:23:20 +0000
Message-ID: <553898.patch.4cff67003872@nixpkgs.nixlore.dev>
In-Reply-To: <553898@nixpkgs.nixlore.dev>
References: <553898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553898/commits/4cff6700387254a11638b46dcb2604f6c6585bdc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After experienced on x86_64-linux too.
---
 .../development/python-modules/beets/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 45afedebebd0..4a82ae57360d 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -198,15 +198,13 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  disabledTestPaths =
-    finalAttrs.finalPackage.passthru.plugins.disabledTestPaths
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Flaky: several tests fail randomly with:
-      # if not self._poll(timeout):
-      #   raise Empty
-      #   _queue.Empty
-      "test/plugins/test_bpd.py"
-    ];
+  disabledTestPaths = finalAttrs.finalPackage.passthru.plugins.disabledTestPaths ++ [
+    # Flaky: several tests fail randomly with:
+    # if not self._poll(timeout):
+    #   raise Empty
+    #   _queue.Empty
+    "test/plugins/test_bpd.py"
+  ];
   disabledTests = extraDisabledTests ++ [
     # touches network
     "test_merge_duplicate_album"
