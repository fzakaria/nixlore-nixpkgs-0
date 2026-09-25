From: "Panzhunter" <76540501+Panzhunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: fix Wayland icon by matching app_id to desktop file basename
Date: Fri, 25 Sep 2026 01:35:59 +0000
Message-ID: <566693.patch.ced924d832b4@nixpkgs.nixlore.dev>
In-Reply-To: <566693@nixpkgs.nixlore.dev>
References: <566693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566693/commits/ced924d832b403001e63401d966d077f7681b4da
X-GitHub-Login: Panzhunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Joplin's icon is missing and shows with a generic placeholder instead of the application icon. Joplin desktop is built with the app_id of appimagekit-joplin and the makeDesktopItem name attribute, which controls the .desktop file basename, is currently joplin.desktop. Since this doesn't match the app_id, Wayland DEs aren't able to match the application window to the desktop icon.

This affects all Wayland DEs and X11 will be unaffected.

Tested on GNOME Wayland: verified WAYLAND_DEBUG=1 joplin-desktop | grep set_app_id shows appimagekit-joplin, and confirmed the Joplin icon appears correctly in the GNOME Activities overview when the app is running, instead of a generic placeholder.

Assisted-by: opencode
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 86c3c59344d5..87497568a827 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -228,7 +228,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "joplin";
+      name = "appimagekit-joplin";
       desktopName = "Joplin";
       exec = "joplin-desktop %U";
       icon = "joplin";
