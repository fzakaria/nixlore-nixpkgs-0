From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qogir-cursors-recolored: init at 0-unstable-2023-10-03
Date: Sat, 09 Aug 2025 21:41:56 +0000
Message-ID: <432364.patch.db7c8e652cb2@nixpkgs.nixlore.dev>
In-Reply-To: <432364@nixpkgs.nixlore.dev>
References: <432364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432364/commits/db7c8e652cb2f2fe57083e6ae32dc2308aef4071
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qo/qogir-cursors-recolored/package.nix    | 142 ++++++++++++++++++
 1 file changed, 142 insertions(+)
 create mode 100644 pkgs/by-name/qo/qogir-cursors-recolored/package.nix

diff --git a/pkgs/by-name/qo/qogir-cursors-recolored/package.nix b/pkgs/by-name/qo/qogir-cursors-recolored/package.nix
new file mode 100644
index 000000000000..27032e4cae87
--- /dev/null
+++ b/pkgs/by-name/qo/qogir-cursors-recolored/package.nix
@@ -0,0 +1,142 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  themeVariants ? [ ],
+  catppuccinColorVariants ? [ ],
+  draculaColorVariants ? [ ],
+  gruvboxColorVariants ? [ ],
+  originalColorVariants ? [ ],
+}:
+
+let
+  pname = "qogir-cursors-recolored";
+  version = "0-unstable-2023-10-03";
+
+  availableThemeVariants = [
+    "Catppuccin"
+    "Dracula"
+    "Gruvbox"
+    "Original"
+  ];
+
+  availableColorVariants = {
+    Catppuccin = [
+      "Blue"
+      "Flamingo"
+      "Green"
+      "Macchiato"
+      "Maroon"
+      "Mauve"
+      "Peach"
+      "Pink"
+      "Red"
+      "Rosewater"
+      "Sapphire"
+      "Sky"
+      "Yellow"
+    ];
+    Dracula = [
+      "Cyan"
+      "Green"
+      "Orange"
+      "Pink"
+      "Purple"
+      "Red"
+      "Teddy"
+      "Yellow"
+    ];
+    Gruvbox = [
+      "Aqua"
+      "Black"
+      "Blue"
+      "Gray"
+      "Green"
+      "Mojas84"
+      "Orange"
+      "Purple"
+      "White"
+    ];
+    Original = [
+      "Blue"
+      "Purple"
+      "Joris"
+      "Joris2"
+      "Joris3"
+      "Joris4"
+    ];
+  };
+in
+
+lib.checkListOfEnum "${pname}: theme variants" availableThemeVariants themeVariants
+  lib.checkListOfEnum
+  "${pname}: catppuccin color variants"
+  availableColorVariants.Catppuccin
+  catppuccinColorVariants
+  lib.checkListOfEnum
+  "${pname}: dracula color variants"
+  availableColorVariants.Dracula
+  draculaColorVariants
+  lib.checkListOfEnum
+  "${pname}: gruvbox color variants"
+  availableColorVariants.Gruvbox
+  gruvboxColorVariants
+  lib.checkListOfEnum
+  "${pname}: original color variants"
+  availableColorVariants.Original
+  originalColorVariants
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname version;
+
+    src = fetchFromGitHub {
+      owner = "TeddyBearKilla";
+      repo = "Qogir-Cursors-Recolored";
+      rev = "0d2c6be805cb5b8744faa6d046c5b50e90e71a06";
+      hash = "sha256-MomchdS1H5EmjhNUp0khaPxXE5CYoP8WlGgYEhXU21A=";
+    };
+
+    installPhase =
+      let
+        dist = {
+          Catppuccin = "cat";
+          Dracula = "dracula";
+          Gruvbox = "gruvbox";
+        };
+        withAlternate = xs: xs': if xs != [ ] then xs else xs';
+        themeVariants' = withAlternate themeVariants availableThemeVariants;
+        colorVariants = {
+          Catppuccin = withAlternate catppuccinColorVariants availableColorVariants.Catppuccin;
+          Dracula = withAlternate draculaColorVariants availableColorVariants.Dracula;
+          Gruvbox = withAlternate gruvboxColorVariants availableColorVariants.Gruvbox;
+          Original = withAlternate originalColorVariants availableColorVariants.Original;
+        };
+      in
+      ''
+        runHook preInstall
+
+        mkdir -p $out/share/icons
+
+        ${lib.concatMapStringsSep "\n" (
+          theme:
+          lib.concatMapStringsSep "\n" (color: ''
+            ln -s \
+              "$src/colors/${theme}/${color}/dist-${
+                lib.optionalString (theme != "Original") (dist.${theme} + "-")
+              }${lib.toLower color}" \
+              "$out/share/icons/Qogir-Recolored-${theme}-${color}"
+          '') colorVariants.${theme}
+        ) themeVariants'}
+
+        runHook postInstall
+      '';
+
+    meta = {
+      description = "Recoloring of the Qogir Cursors x-cursor theme";
+      homepage = "https://github.com/TeddyBearKilla/Qogir-Cursors-Recolored";
+      maintainers = with lib.maintainers; [ mushrowan ];
+      platforms = lib.platforms.all;
+      license = lib.licenses.gpl3Plus;
+    };
+  }
