From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python312.pkg.beets: re-enable test_reject_different_art
Date: Thu, 16 Oct 2025 10:15:27 +0000
Message-ID: <452540.patch.a1e0137d061d@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540/commits/a1e0137d061d7ffb24d1bb4fd6f6b1e6bcd8f41c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After comments at: https://github.com/beetbox/beets/issues/5880
---
 pkgs/development/python-modules/beets/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 4d32f27040f7..bb6a8822fa56 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -231,8 +231,6 @@ buildPythonPackage rec {
       "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_resize"
     ];
   disabledTests = extraDisabledTests ++ [
-    # https://github.com/beetbox/beets/issues/5880
-    "test_reject_different_art"
     # touches network
     "test_merge_duplicate_album"
     # The existence of the dependency reflink (see comment above), causes this
