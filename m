From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mighty-mike: fix build, move icon to spec-compliant location
Date: Mon, 02 Mar 2026 10:34:13 +0000
Message-ID: <495783.patch.81d99730ad0d@nixpkgs.nixlore.dev>
In-Reply-To: <495783@nixpkgs.nixlore.dev>
References: <495783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495783/commits/81d99730ad0d497fffeed58b9ba58178df04039c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mighty-mike/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
index 5abe538e8424..7a9dde75e34b 100644
--- a/pkgs/by-name/mi/mighty-mike/package.nix
+++ b/pkgs/by-name/mi/mighty-mike/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   SDL2,
   cmake,
+  libGL,
   makeWrapper,
   unstableGitUpdater,
 }:
@@ -26,7 +27,10 @@ stdenv.mkDerivation {
     makeWrapper
   ];
 
-  buildInputs = [ SDL2 ];
+  buildInputs = [
+    SDL2
+    libGL
+  ];
 
   strictDeps = true;
 
@@ -40,8 +44,7 @@ stdenv.mkDerivation {
     wrapProgram $out/bin/MightyMike --chdir "$out/share/MightyMike"
 
     install -Dm644 $src/packaging/io.jor.mightymike.desktop $out/share/applications/mightymike.desktop
-    install -Dm644 $src/packaging/io.jor.mightymike.png $out/share/pixmaps/mightymike-desktopicon.png
-
+    install -Dm644 $src/packaging/io.jor.mightymike.png -t $out/share/icons/hicolor/512x512/apps
     runHook postInstall
   '';
 
