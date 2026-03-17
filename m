From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubstaff: fix missing desktop item icon
Date: Tue, 17 Mar 2026 21:12:56 +0000
Message-ID: <500836.patch.59b42c632c8a@nixpkgs.nixlore.dev>
In-Reply-To: <500836@nixpkgs.nixlore.dev>
References: <500836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500836/commits/59b42c632c8a8a6be3a848e89c202e984815a5e9
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Symlinked the `hubstaff-color.png` files directly into `$out/share/icons/hicolor/` for all provided resolutions so desktop environments can properly locate the application icon.
- Updated the `icon` attribute in `makeDesktopItem` from `hubstaff` to `hubstaff-color` to accurately match the filenames provided in the package.
---
 pkgs/by-name/hu/hubstaff/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index d1a490cc76c9..d4f97a31b95a 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation {
       name = "netsoft-com.netsoft.hubstaff";
       desktopName = "Hubstaff";
       exec = "HubstaffClient";
-      icon = "hubstaff";
+      icon = "hubstaff-color";
       comment = "Time tracking software";
       categories = [
         "Office"
@@ -119,6 +119,13 @@ stdenv.mkDerivation {
 
     # Why is this needed? SEGV otherwise.
     ln -s $opt/data/resources $opt/x86_64/resources
+
+    # Link icons to the standard directory
+    for dir in $opt/data/resources/hicolor/[0-9]*x[0-9]*; do
+      size=$(basename "$dir")
+      mkdir -p $out/share/icons/hicolor/$size/apps
+      ln -s $dir/apps/hubstaff-color.png $out/share/icons/hicolor/$size/apps/hubstaff-color.png
+    done
     runHook postInstall
   '';
 
