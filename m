From: "xZecora" <111700bh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratpoison: changed source from tarball to git repo
Date: Fri, 15 May 2026 03:36:13 +0000
Message-ID: <520304.patch.8251c78340c1@nixpkgs.nixlore.dev>
In-Reply-To: <520304@nixpkgs.nixlore.dev>
References: <520304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520304/commits/8251c78340c17689f704b3d9e38e189c60abffb8
X-GitHub-Login: xZecora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added self as maintainer
---
 pkgs/by-name/ra/ratpoison/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index 96e0e17305dc..48ee0538f4dd 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
   autoreconfHook,
   fontconfig,
   freetype,
@@ -21,11 +21,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ratpoison";
-  version = "1.4.9";
+  version = "1.4.9-unstable-2021-05-27";
 
-  src = fetchurl {
-    url = "mirror://savannah/ratpoison/ratpoison-${finalAttrs.version}.tar.xz";
-    hash = "sha256-2Y+kvgJezKRTxAf/MRqzlJ8p8g1tir7fjwcWuF/I0fE=";
+  src = fetchgit {
+    url = "https://git.savannah.nongnu.org/git/ratpoison.git";
+    rev = "db94d4971d8dcae736cf5246ef7d0454aa345ac0";
+    sha256 = "sha256-YRzSQVLZ1W4usRWi4xTTQweYj9tNslUidw02V47VkP4=";
   };
 
   nativeBuildInputs = [
@@ -95,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     mainProgram = "ratpoison";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ vitrial ];
     inherit (libx11.meta) platforms;
   };
 })
