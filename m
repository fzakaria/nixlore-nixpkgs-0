From: "Oscar Gabriel Lezcano Ortellado" <161733470+OscarLezcano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imageio: disable broken png tests
Date: Thu, 29 Oct 2026 21:18:29 +0000
Message-ID: <580682.patch.2fd52b4e8b15@nixpkgs.nixlore.dev>
In-Reply-To: <580682@nixpkgs.nixlore.dev>
References: <580682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580682/commits/2fd52b4e8b15096dd966d36de265d71d6d858687
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable `test_png_16bit` and `test_png` as they fail during pytest execution with `ValueError: Invalid mode for data type` under Python 3.13 and current Pillow versions.

(cherry picked from commit e0619c26a7df95f502da58ab971350817371e7fa)
---
 pkgs/development/python-modules/imageio/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index ac008f45da4f..58859e68fadf 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -100,8 +100,13 @@ buildPythonPackage rec {
 
   disabledTestMarks = [ "needs_internet" ];
 
-  # These tests require the old and vulnerable freeimage binaries; skip.
-  disabledTestPaths = [ "tests/test_freeimage.py" ];
+  disabledTestPaths = [
+    # These tests require the old and vulnerable freeimage binaries; skip.
+    "tests/test_freeimage.py"
+    # These tests require an older version of pillow
+    "tests/test_pillow.py::test_png_16bit"
+    "tests/test_pillow_legacy.py::test_png"
+  ];
 
   preCheck = ''
     export IMAGEIO_USERDIR=$(mktemp -d)
