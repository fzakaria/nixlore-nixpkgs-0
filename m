From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] cinnamon-control-center: 6.4.2 -> 6.6.0
Date: Tue, 25 Nov 2025 15:49:46 +0000
Message-ID: <464969.patch.6dca0d1ad2eb@nixpkgs.nixlore.dev>
In-Reply-To: <464969@nixpkgs.nixlore.dev>
References: <464969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464969/commits/6dca0d1ad2eb3f892661b128234a1cd3b851ea9e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-control-center/compare/6.4.2...6.6.0
---
 .../ci/cinnamon-control-center/package.nix    | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-control-center/package.nix b/pkgs/by-name/ci/cinnamon-control-center/package.nix
index d3b3fd3a28a6..c5ffbc51c84e 100644
--- a/pkgs/by-name/ci/cinnamon-control-center/package.nix
+++ b/pkgs/by-name/ci/cinnamon-control-center/package.nix
@@ -12,19 +12,15 @@
   libxml2,
   colord,
   polkit,
-  libxkbfile,
   cinnamon-menus,
-  libgnomekbd,
-  libxklavier,
   networkmanager,
   libgudev,
   libwacom,
   wrapGAppsHook3,
-  glibc,
   libnma,
+  libXi,
   modemmanager,
-  xorg,
-  gdk-pixbuf,
+  xorgproto,
   meson,
   ninja,
   cinnamon-translations,
@@ -34,13 +30,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-control-center";
-  version = "6.4.2";
+  version = "6.6.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-control-center";
     tag = version;
-    hash = "sha256-nw70sbiz3+dp40WP957hOVo/mQOg2MJknZNN5Kw/Q/0=";
+    hash = "sha256-TjTwtTFbiC4A4qe9TIyZJtGrSymujhEgM8SpZQ92RZA=";
   };
 
   buildInputs = [
@@ -50,19 +46,15 @@ stdenv.mkDerivation rec {
     cinnamon-desktop
     libnotify
     cinnamon-menus
-    libxml2
     polkit
-    libgnomekbd
-    libxklavier
     colord
     libgudev
     libwacom
     networkmanager
     libnma
+    libXi
     modemmanager
-    xorg.libXxf86misc
-    xorg.libxkbfile
-    gdk-pixbuf
+    xorgproto
     upower
   ];
 
@@ -76,6 +68,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    libxml2 # xmllint
     pkg-config
     meson
     ninja
