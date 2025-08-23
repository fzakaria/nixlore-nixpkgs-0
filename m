From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] lxde.lxappearance: change upstream source
Date: Sat, 23 Aug 2025 07:38:30 +0000
Message-ID: <436105.patch.392d256429a4@nixpkgs.nixlore.dev>
In-Reply-To: <436105@nixpkgs.nixlore.dev>
References: <436105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105/commits/392d256429a46badb213afba4f26272190bacd5f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lxde/core/lxappearance/default.nix        | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/lxde/core/lxappearance/default.nix b/pkgs/desktops/lxde/core/lxappearance/default.nix
index f7d297f0f423..e0c3f44d67a4 100644
--- a/pkgs/desktops/lxde/core/lxappearance/default.nix
+++ b/pkgs/desktops/lxde/core/lxappearance/default.nix
@@ -1,29 +1,39 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   intltool,
   pkg-config,
   libX11,
   gtk2,
   gtk3,
+  libxslt,
+  docbook_xsl,
   wrapGAppsHook3,
   withGtk3 ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lxappearance";
   version = "0.6.3";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/project/lxde/LXAppearance/${pname}-${version}.tar.xz";
-    sha256 = "0f4bjaamfxxdr9civvy55pa6vv9dx1hjs522gjbbgx7yp1cdh8kj";
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxappearance";
+    tag = finalAttrs.version;
+    hash = "sha256-YxU6jikCRmV2b+080nyMFU9FCMlz77KIqJqoCHVjp8M=";
   };
 
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [
     pkg-config
     intltool
     wrapGAppsHook3
+    autoreconfHook
+    libxslt
+    docbook_xsl
   ];
 
   buildInputs = [
@@ -35,6 +45,8 @@ stdenv.mkDerivation rec {
     ./lxappearance-0.6.3-xdg.system.data.dirs.patch
   ];
 
+  env.XSLTPROC = lib.getExe' libxslt "xsltproc";
+
   configureFlags = lib.optional withGtk3 "--enable-gtk3";
 
   meta = with lib; {
@@ -45,4 +57,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ romildo ];
   };
-}
+})
