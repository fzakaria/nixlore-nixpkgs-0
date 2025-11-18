From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib3270: 5.4 -> 5.5.0
Date: Tue, 18 Nov 2025 01:49:39 +0000
Message-ID: <462751.patch.04101ed00401@nixpkgs.nixlore.dev>
In-Reply-To: <462751@nixpkgs.nixlore.dev>
References: <462751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462751/commits/04101ed00401020145529b3fd22e916309635158
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Release: https://github.com/PerryWerneck/lib3270/releases/tag/5.5.0
- Diff: https://github.com/PerryWerneck/lib3270/compare/5.4...5.5.0
---
 pkgs/by-name/li/lib3270/package.nix | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/li/lib3270/package.nix b/pkgs/by-name/li/lib3270/package.nix
index dad56b9ffd40..1b3d2183ef11 100644
--- a/pkgs/by-name/li/lib3270/package.nix
+++ b/pkgs/by-name/li/lib3270/package.nix
@@ -2,33 +2,29 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  which,
   pkg-config,
-  autoconf,
-  automake,
-  libtool,
   gettext,
   openssl,
   curl,
+  meson,
+  ninja,
 }:
 
 stdenv.mkDerivation rec {
   pname = "lib3270";
-  version = "5.4";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "PerryWerneck";
     repo = "lib3270";
     rev = version;
-    hash = "sha256-w6Bg+TvSDAuZwtu/nyAIuq6pgheM5nXtfuryECfnKng=";
+    hash = "sha256-AGS7RkMeVKe2Ed5Aj3oHdbiGMoYGmq2Wlkcd4wSm4J8=";
   };
 
   nativeBuildInputs = [
-    which
     pkg-config
-    autoconf
-    automake
-    libtool
+    meson
+    ninja
   ];
 
   buildInputs = [
@@ -37,15 +33,6 @@ stdenv.mkDerivation rec {
     curl
   ];
 
-  postPatch = ''
-    # Patch the required version.
-    sed -i -e "s/20211118/19800101/" src/core/session.c
-  '';
-
-  preConfigure = ''
-    NOCONFIGURE=1 sh autogen.sh
-  '';
-
   enableParallelBuilding = true;
 
   meta = with lib; {
