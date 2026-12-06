From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] txt2man: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:51 +0000
Message-ID: <598343.patch.227ccd302449@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/227ccd3024493eb34c6676c83d47a66b2714be2c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txt2man/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tx/txt2man/package.nix b/pkgs/by-name/tx/txt2man/package.nix
index 632b75f83c43..99948ab446fa 100644
--- a/pkgs/by-name/tx/txt2man/package.nix
+++ b/pkgs/by-name/tx/txt2man/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   coreutils,
   gawk,
 }:
@@ -17,6 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Aqi5PNNaaM/tr9A/7vKeafYKYIs/kHbwHzE7+R/9r9s=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of txt2man, src2man and bookman
+  buildInputs = [ bashNonInteractive ];
+
   makeFlags = [
     "prefix=${placeholder "out"}"
   ];
