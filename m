From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xmp: modernize
Date: Fri, 31 Jul 2026 01:01:20 +0000
Message-ID: <547606.patch.4091d651a6a0@nixpkgs.nixlore.dev>
In-Reply-To: <547606@nixpkgs.nixlore.dev>
References: <547606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547606/commits/4091d651a6a0eb487d333f8b607d723d436139ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/xm/xmp/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xm/xmp/package.nix b/pkgs/by-name/xm/xmp/package.nix
index ed3afd8de515..2120271eed1b 100644
--- a/pkgs/by-name/xm/xmp/package.nix
+++ b/pkgs/by-name/xm/xmp/package.nix
@@ -8,14 +8,17 @@
   libxmp,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xmp";
   version = "4.3.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "libxmp";
     repo = "xmp-cli";
-    rev = "${pname}-${version}";
+    tag = "xmp-${finalAttrs.version}";
     hash = "sha256-vy1e/d70c2sMOBEPfAdaPrUQ77BQDJkUNwE9BCFIXeg=";
   };
 
@@ -28,9 +31,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Extended module player";
     homepage = "https://xmp.sourceforge.net/";
-    changelog = "https://github.com/libxmp/xmp-cli/blob/${src.rev}/Changelog";
+    changelog = "https://github.com/libxmp/xmp-cli/blob/${finalAttrs.src.rev}/Changelog";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
+    maintainers = [ ];
     mainProgram = "xmp";
   };
-}
+})
