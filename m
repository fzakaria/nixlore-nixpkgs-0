From: "Max Wipfli" <mail@maxwipfli.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyflakes: disable failing test for PyPy3
Date: Thu, 07 Aug 2025 10:00:45 +0000
Message-ID: <431707.patch.20d8a653d0a8@nixpkgs.nixlore.dev>
In-Reply-To: <431707@nixpkgs.nixlore.dev>
References: <431707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431707/commits/20d8a653d0a826994e59c9bddede2b7d58598b1c
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_misencodedFileUTF16 fails with PyPy3 as it outputs a different
error message than CPython.
---
 pkgs/development/python-modules/pyflakes/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyflakes/default.nix b/pkgs/development/python-modules/pyflakes/default.nix
index 3620594cfb76..821ce3d55f77 100644
--- a/pkgs/development/python-modules/pyflakes/default.nix
+++ b/pkgs/development/python-modules/pyflakes/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
   disabledTests = lib.optionals isPyPy [
     # https://github.com/PyCQA/pyflakes/issues/779
     "test_eofSyntaxError"
+    "test_misencodedFileUTF16"
     "test_misencodedFileUTF8"
     "test_multilineSyntaxError"
   ];
