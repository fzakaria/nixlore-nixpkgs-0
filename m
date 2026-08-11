From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pantheon.wingpanel-with-indicators: use structuredAttrs instead of passAsFile
Date: Tue, 11 Aug 2026 12:54:38 +0000
Message-ID: <551482.patch.e22558044461@nixpkgs.nixlore.dev>
In-Reply-To: <551482@nixpkgs.nixlore.dev>
References: <551482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551482/commits/e225580444614fbd7a07f2105cbe5ec5ea4c544a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix b/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
index 8bdbbffac072..5a88f9eee19f 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
@@ -30,8 +30,6 @@ stdenv.mkDerivation {
   ]
   ++ selectedIndicators;
 
-  passAsFile = [ "paths" ];
-
   nativeBuildInputs = [
     glib
     wrapGAppsHook3
@@ -48,7 +46,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out
-    for i in $(cat $pathsPath); do
+    for i in "''${paths[@]}"; do
       ${lndir}/bin/lndir -silent $i $out
     done
   '';
@@ -60,5 +58,7 @@ stdenv.mkDerivation {
     )
   '';
 
+  __structuredAttrs = true;
+
   inherit (wingpanel) meta;
 }
