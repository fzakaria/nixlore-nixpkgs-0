From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karlyriceditor: move icon to spec-compliant location
Date: Tue, 10 Mar 2026 23:03:04 +0000
Message-ID: <498661.patch.c69f82d19724@nixpkgs.nixlore.dev>
In-Reply-To: <498661@nixpkgs.nixlore.dev>
References: <498661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498661/commits/c69f82d19724a0d614a2b7891131627d23d63209
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karlyriceditor/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
index 1b45cba45e27..61d0c4f2ade5 100644
--- a/pkgs/by-name/ka/karlyriceditor/package.nix
+++ b/pkgs/by-name/ka/karlyriceditor/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "gyunaev";
     repo = "karlyriceditor";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-eW5sO1gjuwIighnlylJQd9QC+07s1MZX/oPyaHIi/Qs=";
   };
 
@@ -47,7 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 bin/karlyriceditor $out/bin/karlyriceditor
     install -Dm644 packages/karlyriceditor.desktop $out/share/applications/karlyriceditor.desktop
-    install -Dm644 packages/karlyriceditor.png $out/share/pixmaps/karlyriceditor.png
+    install -Dm644 packages/karlyriceditor.png $out/share/icons/hicolor/24x24/apps/karlyriceditor.png
+    install -Dm644 src/images/application_icon.png $out/share/icons/hicolor/128x128/apps/karlyriceditor.png
 
     substituteInPlace $out/share/applications/karlyriceditor.desktop \
       --replace-fail 'Icon=/usr/share/pixmaps/karlyriceditor.png' 'Icon=karlyriceditor'
