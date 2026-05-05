From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osmium: don't put icon in not spec-compliant location
Date: Tue, 05 May 2026 16:19:54 +0000
Message-ID: <516934.patch.6d7ebac433d6@nixpkgs.nixlore.dev>
In-Reply-To: <516934@nixpkgs.nixlore.dev>
References: <516934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516934/commits/6d7ebac433d655f45b8fd52e3fb23f3d714444e4
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index 7eb3de6fd611..0b0ea82ec1e3 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,opt,share/{pixmaps,icons/hicolor/256x256/apps}}
+    mkdir -p $out/{bin,opt,share/icons/hicolor/256x256/apps}
 
     mv * $out/opt/
     chmod +x $out/opt/osmium
@@ -76,7 +76,6 @@ stdenv.mkDerivation rec {
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}
 
-    ln -s $out/opt/resources/assets/icons/256x256.png $out/share/pixmaps/osmium.png
     ln -s $out/opt/resources/assets/icons/256x256.png $out/share/icons/hicolor/256x256/apps/osmium.png
 
     ln -s "$desktopItem/share/applications" $out/share
