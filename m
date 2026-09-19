From: "Samir Talwar" <samir@functional.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: Supply the files referenced by the default config.jsonc
Date: Sat, 19 Sep 2026 20:01:22 +0000
Message-ID: <565031.patch.643e93b9cd20@nixpkgs.nixlore.dev>
In-Reply-To: <565031@nixpkgs.nixlore.dev>
References: <565031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565031/commits/643e93b9cd206f2ff419ef2f20b0c770dcc14c99
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default config.jsonc depends on mediaplayer.py and power_menu.xml,
so we package them too, and rewrite the config file to reference them.

If waybar is built without the media player, the configuration is not
removed; it will remain broken (as before).

Users who modify the default configuration will need to supply their own
copies in a stable location.
---
 pkgs/by-name/wa/waybar/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index c7f454a67efc..1c6f25fba487 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -192,11 +192,20 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail /bin/sh ${lib.getExe' bash "sh"}
   '';
 
-  preFixup = lib.optionalString withMediaPlayer ''
+  # The default config.jsonc depends on mediaplayer.py and power_menu.xml, so
+  # we package them too, and rewrite the config file to reference them.
+  # Users who modify the default configuration will need to supply their own
+  # copies in a stable location.
+  preFixup = ''
+    sed -i 's#$HOME/\.config/waybar#'$out'/etc/xdg/waybar#g' $out/etc/xdg/waybar/config.jsonc
+
+    cp $src/resources/custom_modules/power_menu.xml $out/etc/xdg/waybar/power_menu.xml
+  ''
+  + lib.optionalString withMediaPlayer ''
     cp $src/resources/custom_modules/mediaplayer.py $out/bin/waybar-mediaplayer.py
-
     wrapProgram $out/bin/waybar-mediaplayer.py \
       --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"
+    ln -sf $out/bin/waybar-mediaplayer.py $out/etc/xdg/waybar/mediaplayer.py
   '';
 
   nativeInstallCheckInputs = [
