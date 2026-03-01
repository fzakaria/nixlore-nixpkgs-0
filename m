From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/94] xdaliclock: move icon to spec-compliant location
Date: Sun, 01 Mar 2026 11:33:19 +0000
Message-ID: <495495.patch.b0ac7dbd5e3e@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495/commits/b0ac7dbd5e3e81ffc0f7fcd2aa4f5a079477ac39
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdaliclock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdaliclock/package.nix b/pkgs/by-name/xd/xdaliclock/package.nix
index f1c9acd08902..90c209b5c17f 100644
--- a/pkgs/by-name/xd/xdaliclock/package.nix
+++ b/pkgs/by-name/xd/xdaliclock/package.nix
@@ -29,14 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preInstall = ''
-    mkdir -vp $out/bin $out/share/man/man1 $out/share/gsettings-schemas/$name/glib-2.0/schemas $out/share/pixmaps $out/share/applications
+    mkdir -vp $out/bin $out/share/man/man1 $out/share/gsettings-schemas/$name/glib-2.0/schemas $out/share/icons/hicolor/512x512/apps $out/share/applications
 
     # https://www.jwz.org/blog/2022/08/dali-clock-2-45-released/#comment-236762
     gappsWrapperArgs+=(--set MESA_GL_VERSION_OVERRIDE 3.1)
   '';
 
   installFlags = [
-    "GTK_ICONDIR=${placeholder "out"}/share/pixmaps/"
+    "GTK_ICONDIR=${placeholder "out"}/share/icons/hicolor/512x512/apps"
     "GTK_APPDIR=${placeholder "out"}/share/applications/"
   ];
 
