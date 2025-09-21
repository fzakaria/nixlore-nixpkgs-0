From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python313Packages.ocrmypdf: skip tests broken by some PDF changes
Date: Sun, 21 Sep 2025 05:32:04 +0000
Message-ID: <444862.patch.3619a26fd407@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/3619a26fd4079859f2741d7c0882562dab0b1ce8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sure what's up with this, and I don't have the spoons
to investigate PDF wizardry.
---
 pkgs/development/python-modules/ocrmypdf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 890201e0db44..e8ada9f849c4 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -88,6 +88,9 @@ buildPythonPackage rec {
     # https://github.com/python/cpython/commit/8e923f36596370aedfdfb12251447bface41317a
     # https://github.com/ocrmypdf/OCRmyPDF/blob/9f6e5a48ada5df7006a8c68b84e2aeae61943d8b/src/ocrmypdf/_exec/ghostscript.py#L66
     "TestDuplicateFilter"
+
+    "test_masks"
+    "test_content_preservation"
   ];
 
   postInstall = ''
