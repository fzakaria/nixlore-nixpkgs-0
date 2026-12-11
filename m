From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] json2tsv: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:37 +0000
Message-ID: <600694.patch.a69acb26d630@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/a69acb26d630154812d2a7e4ff89b5867d74c0bd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json2tsv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/js/json2tsv/package.nix b/pkgs/by-name/js/json2tsv/package.nix
index 7a377dbd29ec..b31c5856f7ec 100644
--- a/pkgs/by-name/js/json2tsv/package.nix
+++ b/pkgs/by-name/js/json2tsv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ET5aeuspXn+BNfIxytkACR+Zrr1smDFvdh03fptQ/YQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/jaq
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     substituteInPlace jaq --replace "json2tsv" "$out/bin/json2tsv"
   '';
