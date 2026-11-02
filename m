From: "DuskyElf" <duskyelf.dev+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.fpdf2: disable test failing with Pillow 13.0.0
Date: Mon, 02 Nov 2026 13:11:17 +0000
Message-ID: <582228.patch.badc2ca956a1@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/badc2ca956a1472ced426e973304358e8bc8a3a5
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_image_with_explicit_dimensions compares against a reference PDF
generated under Pillow 12. Upstream regenerated it for Pillow 13 on
main (py-pdf/fpdf2#2043, commit 597cfff); the fix rides 2.9.0, so
disable the test until the update lands.

Fixes NixOS/nixpkgs#580380. Upstream: py-pdf/fpdf2#2085.

Not-cherry-picked-because: release-26.05 only, master still has Pillow 12.3 where the test passes

Assisted-by: OpenCode:muse-spark-1.3-contributor
---
 pkgs/development/python-modules/fpdf2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
index 888b5e0b7381..16c77e94227f 100644
--- a/pkgs/development/python-modules/fpdf2/default.nix
+++ b/pkgs/development/python-modules/fpdf2/default.nix
@@ -55,6 +55,7 @@ buildPythonPackage rec {
     "test_page_background" # tries to download file
     "test_twitter_emoji_shaping" # hash mismatch
     "test_twitter_emoji_text" # hash mismatch
+    "test_image_with_explicit_dimensions" # hash mismatch with Pillow 13, fixed upstream in 2.9.0
   ];
 
   meta = {
