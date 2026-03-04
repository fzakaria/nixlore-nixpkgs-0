From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] premid: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 00:40:23 +0000
Message-ID: <496408.patch.52d0b3081c30@nixpkgs.nixlore.dev>
In-Reply-To: <496408@nixpkgs.nixlore.dev>
References: <496408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496408/commits/52d0b3081c3067e3aeeef091364bc4209ac869a2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/premid/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 5f4bff2fcb04..cf302806e539 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -123,7 +123,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    mkdir -p $out/{bin,opt/PreMiD,share/pixmaps}
+    runHook preInstall
+    mkdir -p $out/{bin,opt/PreMiD,share/icons/hicolor/1024x1024/apps}
     mv * $out/opt/PreMiD
 
     chmod +x $out/opt/PreMiD/${pname}
@@ -136,11 +137,12 @@ stdenv.mkDerivation rec {
         --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${pname}
 
     ln -s $out/opt/PreMiD/${pname} $out/bin/
+    runHook postInstall
   '';
 
   # This is the icon used by the desktop file
   postInstall = ''
-    ln -s $out/opt/PreMiD/assets/appIcon.png $out/share/pixmaps/${pname}.png
+    ln -s $out/opt/PreMiD/assets/appIcon.png $out/share/icons/hicolor/1024x1024/apps/premid.png
   '';
 
   desktopItems = [
