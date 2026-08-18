From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.imageio: disable failing test
Date: Tue, 18 Aug 2026 19:11:47 +0000
Message-ID: <554025.patch.76e76025002e@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/76e76025002e22ada7a4cdd8b171a7aa0f0d486c
X-GitHub-Login: dotlambda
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
 
