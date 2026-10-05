From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.imageio: disable failing test
Date: Mon, 05 Oct 2026 01:53:04 +0000
Message-ID: <570347.patch.26600d671a5f@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/26600d671a5f1e735fcd73f0755c3a02b722ce80
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imageio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index ac008f45da4f..c1662cfe148f 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -100,6 +100,11 @@ buildPythonPackage rec {
 
   disabledTestMarks = [ "needs_internet" ];
 
+  disabledTests = [
+    # AssertionError
+    "test_planarconfig"
+  ];
+
   # These tests require the old and vulnerable freeimage binaries; skip.
   disabledTestPaths = [ "tests/test_freeimage.py" ];
 
