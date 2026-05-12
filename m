From: =?utf-8?q?H=C4=93sperus?= <hesprs@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove redundant comments
Date: Tue, 12 May 2026 15:35:54 +0000
Message-ID: <519461.patch.ea28c5d6b7b8@nixpkgs.nixlore.dev>
In-Reply-To: <519461@nixpkgs.nixlore.dev>
References: <519461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519461/commits/ea28c5d6b7b84f0a657ea6975a201a24f73ac826
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 831162a2a61c..44302349e30a 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -108,15 +108,11 @@ let
       runHook preInstall
 
       mkdir -p $out/bin $out/share/obsidian
-
-      # Copy extracted contents to the share directory
       cp -a ./* $out/share/obsidian/
 
-      # The bundled Electron wrapper executable
       OBSIDIAN_BIN="$out/share/obsidian/obsidian"
       chmod +x "$OBSIDIAN_BIN"
 
-      # Wrap the BUNDLED binary with explicit runtime paths
       makeWrapper "$OBSIDIAN_BIN" $out/bin/obsidian \
         --run 'if ${pkgs.procps}/bin/pgrep -f "gnome-keyring" >/dev/null 2>&1; then export _OBS_PASS="--password-store=gnome-libsecret"; elif ${pkgs.procps}/bin/pgrep -f "kwallet" >/dev/null 2>&1; then export _OBS_PASS="--password-store=kwallet6"; else export _OBS_PASS=""; fi' \
         --add-flags "\$_OBS_PASS" \
@@ -133,15 +129,12 @@ let
         --set GSETTINGS_SCHEMA_DIR "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}" \
         --prefix XDG_DATA_DIRS : "${pkgs.gtk3}/share:${pkgs.gsettings-desktop-schemas}/share"
 
-      # Install CLI if present
       if [ -f "$out/share/obsidian/obsidian-cli" ]; then
         install -m 755 -D "$out/share/obsidian/obsidian-cli" $out/bin/obsidian-cli
       fi
 
-      # Install desktop entry
       install -m 444 -D "${desktopItem}/share/applications/"* -t $out/share/applications/
 
-      # Generate icons from SVG
       for size in 16 24 32 48 64 128 256 512; do
         mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
         magick -background none ${icon} -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/obsidian.png
