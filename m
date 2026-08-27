From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor4: fix desktop file
Date: Thu, 27 Aug 2026 20:34:06 +0000
Message-ID: <557158.patch.72239d39ca6a@nixpkgs.nixlore.dev>
In-Reply-To: <557158@nixpkgs.nixlore.dev>
References: <557158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557158/commits/72239d39ca6adafeaa24025fc6751edd0e489bf2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masterpdfeditor4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/masterpdfeditor4/package.nix b/pkgs/by-name/ma/masterpdfeditor4/package.nix
index 84b70d3cad60..2fd5a2f950c9 100644
--- a/pkgs/by-name/ma/masterpdfeditor4/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor4/package.nix
@@ -35,9 +35,9 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
 
     substituteInPlace masterpdfeditor4.desktop \
-      --replace 'Exec=/opt/master-pdf-editor-4' "Exec=$out/bin" \
-      --replace 'Path=/opt/master-pdf-editor-4' "Path=$out/bin" \
-      --replace 'Icon=/opt/master-pdf-editor-4' "Icon=masterpdfeditor4"
+      --replace-fail 'Exec=/opt/master-pdf-editor-4/' "Exec=" \
+      --replace-fail 'Path=/opt/master-pdf-editor-4' "" \
+      --replace-fail 'Icon=/opt/master-pdf-editor-4/masterpdfeditor4.png' "Icon=masterpdfeditor4"
 
     install -Dm644 -t $out/share/icons/hicolor/128x128/apps masterpdfeditor4.png
     install -Dm644 -t $out/share/applications masterpdfeditor4.desktop
