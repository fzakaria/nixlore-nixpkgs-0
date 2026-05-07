From: "dan robi" <danielrobidoux49@yahoo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ratpoison: 1.4.9 -> 1.4.10-beta
Date: Thu, 07 May 2026 10:49:17 +0000
Message-ID: <517628.patch.53de6ffeab50@nixpkgs.nixlore.dev>
In-Reply-To: <517628@nixpkgs.nixlore.dev>
References: <517628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517628/commits/53de6ffeab50f97939ae434a2f39cf3111de46d7
X-GitHub-Login: danrobi11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bump to the official 1.4.10-beta release from Savannah.
- Add danrobi11 as maintainer.
---
 maintainers/maintainer-list.nix       | 10 +++++-----
 pkgs/by-name/ra/ratpoison/package.nix | 14 +++++++-------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 51a66d6805eb..1de932eb8393 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5772,11 +5772,11 @@
     githubId = 28959268;
     keys = [ { fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D"; } ];
   };
-  dariof4 = {
-    name = "dariof4";
-    email = "dazedtank@gmail.com";
-    github = "dariof4";
-    githubId = 9992814;
+  danrobi11 = {
+    name = "dan robi";
+    email = "danielrobidoux49@yahoo.ca";
+    github = "danrobi11";
+    githubId = 48020114;
   };
   darkalex = {
     email = "alex.j.tusa@gmail.com";
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index 3ce693368117..878db523228f 100644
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
+  version = "1.4.10-beta";
 
-  src = fetchurl {
-    url = "mirror://savannah/ratpoison/ratpoison-${finalAttrs.version}.tar.xz";
-    hash = "sha256-2Y+kvgJezKRTxAf/MRqzlJ8p8g1tir7fjwcWuF/I0fE=";
+  src = fetchgit {
+    url = "https://git.savannah.nongnu.org/git/ratpoison.git";
+    rev = "a34577dd8662d2cb3f617e187f9f60288d71ccbd";
+    hash = "sha256-FnkfaabXDS5V03u6ZVuX3sRcYk2/mSsKx7Hb6/xndPo=";
   };
 
   nativeBuildInputs = [
@@ -60,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   configureFlags = [
-    # >=1.4.9 requires this even with readline in inputs
     "--enable-history"
   ];
 
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     mainProgram = "ratpoison";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ danrobi11 ];
     inherit (libX11.meta) platforms;
   };
 })
