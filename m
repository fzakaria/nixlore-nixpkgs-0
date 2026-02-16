From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] love_11: move icon to spec-compliant location
Date: Mon, 16 Feb 2026 03:13:00 +0000
Message-ID: <490923.patch.f4bc7f3fa0f6@nixpkgs.nixlore.dev>
In-Reply-To: <490923@nixpkgs.nixlore.dev>
References: <490923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490923/commits/f4bc7f3fa0f69c8dcae7f35c17b58d769b622eb4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 2fe0d4bedc31..15ef843872fc 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -85,15 +85,14 @@ stdenv.mkDerivation rec {
     # Install Linux-specific files (desktop, mime, icons)
     mkdir -p $out/share/applications
     mkdir -p $out/share/mime/packages
-    mkdir -p $out/share/pixmaps
-    mkdir -p $out/share/icons/hicolor/scalable/mimetypes
+    mkdir -p $out/share/icons/hicolor/scalable/{apps,mimetypes}
 
     # Generate desktop file from template
     substitute $src/platform/unix/love.desktop.in $out/share/applications/love.desktop \
       --replace-fail '@bindir@' "$out/bin"
 
     cp $src/platform/unix/love.xml $out/share/mime/packages/
-    cp $src/platform/unix/love.svg $out/share/pixmaps/
+    cp $src/platform/unix/love.svg $out/share/icons/hicolor/scalable/apps
     cp $src/platform/unix/application-x-love-game.svg $out/share/icons/hicolor/scalable/mimetypes/
   ''
   + ''
