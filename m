From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] sentencepiece: set SPM_ENABLE_SHARED=OFF on darwin
Date: Sun, 14 Dec 2025 02:07:09 +0000
Message-ID: <470582.patch.563ed2d28f86@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582/commits/563ed2d28f8630f94a4e6203bdbd3ebee637939e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes segmentation faults on importing sentencepiece module, and it
reflects how wheels for Darwin are built by upstream too.

Fixes #466092
---
 pkgs/by-name/se/sentencepiece/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/se/sentencepiece/package.nix b/pkgs/by-name/se/sentencepiece/package.nix
index 81639b46879e..cb1fcc4c802d 100644
--- a/pkgs/by-name/se/sentencepiece/package.nix
+++ b/pkgs/by-name/se/sentencepiece/package.nix
@@ -36,6 +36,12 @@ stdenv.mkDerivation rec {
       --replace '\$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
   '';
 
+  # On Darwin, non-static build segfaults on python module import.
+  # See: https://github.com/NixOS/nixpkgs/issues/466092
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DSPM_ENABLE_SHARED=OFF"
+  ];
+
   meta = {
     homepage = "https://github.com/google/sentencepiece";
     description = "Unsupervised text tokenizer for Neural Network-based text generation";
