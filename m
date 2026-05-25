From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ttylog: fix repository
Date: Mon, 25 May 2026 08:25:07 +0000
Message-ID: <523922.patch.78f7801e2de3@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/78f7801e2de3d53c4acf31c2b4b926e0164b0d66
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/rocasa/ttylog
---
 pkgs/by-name/tt/ttylog/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tt/ttylog/package.nix b/pkgs/by-name/tt/ttylog/package.nix
index 5a91cb61754c..fd4c48de5b66 100644
--- a/pkgs/by-name/tt/ttylog/package.nix
+++ b/pkgs/by-name/tt/ttylog/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
   cmake,
 }:
 
@@ -9,11 +9,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ttylog";
   version = "0.31";
 
-  src = fetchFromGitHub {
-    owner = "rocasa";
-    repo = "ttylog";
-    rev = finalAttrs.version;
-    sha256 = "0c746bpjpa77vsr88fxk8h1803p5np1di1mpjf4jy5bv5x3zwm07";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/ttylog/ttylog/${finalAttrs.version}/ttylog-${finalAttrs.version}.tar.gz";
+    hash = "sha256-En4uG+vRm1MgZ/ZY55TBLG37JWvwEQvlihyW/EQsEJY=";
   };
 
   nativeBuildInputs = [ cmake ];
