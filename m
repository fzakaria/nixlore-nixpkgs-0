From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] craft-fonts: init at 0.1.0
Date: Wed, 28 Oct 2026 14:52:07 +0000
Message-ID: <580083.patch.002fec4397c3@nixpkgs.nixlore.dev>
In-Reply-To: <580083@nixpkgs.nixlore.dev>
References: <580083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580083/commits/002fec4397c33ccfab95834a1497075a035bee7e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67570627dc6a7a1fbee55b2b60d5fa161c54516e)
---
 pkgs/by-name/cr/craft-fonts/package.nix | 62 +++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/cr/craft-fonts/package.nix

diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
new file mode 100644
index 000000000000..52a257874748
--- /dev/null
+++ b/pkgs/by-name/cr/craft-fonts/package.nix
@@ -0,0 +1,62 @@
+{
+  fetchFromGitHub,
+  installFonts,
+  lib,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "craft-fonts";
+  version = "0-unstable-2026-10-11";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "craft-fonts";
+    rev = "3d9ab3a132ed0eff457e424226a435a901da30d3";
+    hash = "sha256-mNnDzBcOp1X10dzmiW0iBAkb74QjuzMO4slWudxXCTE=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  # The apps read fonts/manifest.txt and the paths it lists from CRAFT_FONTS_DIR,
+  # so mirror upstream's tree here, symlinking to the fonts installFonts installed
+  # instead of copying them, so each font only exists once in $out.
+  postInstall = ''
+    install -d $out/fonts
+    install -m644 fonts/manifest.txt $out/fonts/
+
+    for dir in fonts/*/; do
+      family=$(basename "$dir")
+      install -d "$out/fonts/$family"
+      for file in "$dir"*; do
+        case $file in
+          *.ttf) ln -s "$out/share/fonts/truetype/$(basename "$file")" "$out/fonts/$family/" ;;
+          *.otf) ln -s "$out/share/fonts/opentype/$(basename "$file")" "$out/fonts/$family/" ;;
+          *) install -m644 "$file" "$out/fonts/$family/" ;;
+        esac
+      done
+    done
+  '';
+
+  meta = {
+    description = "Shared font bundle for the ArtCraft application suite (CRAFT_FONTS_DIR)";
+    homepage = "https://github.com/storytold/craft-fonts";
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          mit
+          asl20
+        ])
+        ofl
+      ];
+    maintainers = with lib.maintainers; [
+      cleboost
+      gaelj
+    ];
+    platforms = lib.platforms.all;
+  };
+}
