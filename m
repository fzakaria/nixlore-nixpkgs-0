From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] josm: add the gtk3 schemas for the file chooser
Date: Sun, 06 Sep 2026 20:18:16 +0000
Message-ID: <560672.patch.779e0af9d2a8@nixpkgs.nixlore.dev>
In-Reply-To: <560672@nixpkgs.nixlore.dev>
References: <560672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560672/commits/779e0af9d2a897c230697010eb9ed24b20af1e77
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening a file dialog aborted with "Settings schema
org.gtk.Settings.FileChooser is not installed".

Fixes #557824

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 pkgs/by-name/jo/josm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index 15c014f74cdc..d5b9b467c356 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchsvn,
+  gtk3,
   makeWrapper,
   unzip,
   jre,
@@ -55,9 +56,11 @@ stdenv.mkDerivation {
         cp -R ${srcs.pkg}/usr/share $out
 
         # Add libXxf86vm to path because it is needed by at least Kendzi3D plugin
+        # The GTK file chooser needs the gtk3 gsettings schemas
         makeWrapper ${jre}/bin/java $out/bin/josm \
           --add-flags "${baseJavaOpts} ${extraJavaOpts} -jar $out/share/josm/josm.jar" \
           --prefix LD_LIBRARY_PATH ":" '${libxxf86vm}/lib' \
+          --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
           --prefix _JAVA_AWT_WM_NONREPARENTING : 1 \
           --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp"
       '';
