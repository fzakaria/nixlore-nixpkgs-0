From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.elementary-icon-theme: 8.2.0 -> 9.0.0
Date: Sun, 23 Aug 2026 07:16:22 +0000
Message-ID: <555657.patch.dd22eddde496@nixpkgs.nixlore.dev>
In-Reply-To: <555657@nixpkgs.nixlore.dev>
References: <555657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555657/commits/dd22eddde4963c18956c5a1825ec88f206b6d199
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../artwork/elementary-icon-theme/default.nix    | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix b/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
index c004e68c53c1..fdacba58af80 100644
--- a/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
+++ b/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
@@ -12,15 +12,15 @@
   librsvg,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation rec {
   pname = "elementary-icon-theme";
-  version = "8.2.0-unstable-2026-07-06"; # nixpkgs-update: no auto update
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "icons";
-    rev = "82b7dac6d3661d35fe3e4b32594dc7c7918028e9";
-    hash = "sha256-KoMisPzS/LJVjh1TyyzB8RI+A6dtD+K5+WwhC5jOOnQ=";
+    tag = version;
+    hash = "sha256-WrZxhr7ybIx9CK5zG5Fq6udPt+0HRQIPSwxkCF2tPps=";
   };
 
   nativeBuildInputs = [
@@ -43,6 +43,14 @@ stdenvNoCC.mkDerivation {
     "-Dpalettes=false" # Don't install gimp and inkscape palette files
   ];
 
+  postPatch = ''
+    # Upstream removed the non-fd.o office-calendar icons but left these
+    # alias symlinks dangling (elementary/icons#1435).
+    rm -f apps/16/calendar.svg \
+      mimes/symbolic/text-calendar-symbolic.svg \
+      mimes/symbolic/vcalendar-symbolic.svg
+  '';
+
   postFixup = "gtk-update-icon-cache $out/share/icons/elementary";
 
   passthru = {
