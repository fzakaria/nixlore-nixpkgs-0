From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/67] pop-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:49 +0000
Message-ID: <544598.patch.ca34f7f72703@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/ca34f7f7270397f3e2c4517136e650581009e59a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 .../co/cosmic-settings-daemon/package.nix     |  3 -
 pkgs/by-name/po/pop-gtk-theme/package.nix     | 71 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/po/pop-gtk-theme/package.nix

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index a73cc91a66b7..b18cfc088e55 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -4,7 +4,6 @@
   stdenv,
   rustPlatform,
   makeBinaryWrapper,
-  pop-gtk-theme,
   adw-gtk3,
   pkg-config,
   libpulseaudio,
@@ -31,8 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace src/battery.rs \
-      --replace-fail '/usr/share/sounds/Pop/' '${pop-gtk-theme}/share/sounds/Pop/'
     substituteInPlace src/theme.rs \
       --replace-fail '/usr/share/themes/adw-gtk3' '${adw-gtk3}/share/themes/adw-gtk3'
   '';
diff --git a/pkgs/by-name/po/pop-gtk-theme/package.nix b/pkgs/by-name/po/pop-gtk-theme/package.nix
deleted file mode 100644
index 1fd06b2dcb3b..000000000000
--- a/pkgs/by-name/po/pop-gtk-theme/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  sassc,
-  gtk3,
-  inkscape,
-  optipng,
-  gtk-engine-murrine,
-  gdk-pixbuf,
-  librsvg,
-  python3,
-  buildPackages,
-}:
-
-stdenv.mkDerivation {
-  pname = "pop-gtk-theme";
-  version = "2021-08-19";
-
-  src = fetchFromGitHub {
-    owner = "pop-os";
-    repo = "gtk-theme";
-    rev = "6615e4510485c5dc0b379746acc40f538d987c86";
-    sha256 = "16h03x2m4j4hfwp7pdmw1navcy5q7di38jvigfgf263wajyxbznr";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    sassc
-    gtk3
-    inkscape
-    optipng
-    python3
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    librsvg
-  ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  postPatch = ''
-    patchShebangs .
-
-    for file in $(find -name render-\*.sh); do
-      substituteInPlace "$file" \
-        --replace 'INKSCAPE="/usr/bin/inkscape"' \
-                  'INKSCAPE="${buildPackages.inkscape}/bin/inkscape"' \
-        --replace 'OPTIPNG="/usr/bin/optipng"' \
-                  'OPTIPNG="${buildPackages.optipng}/bin/optipng"'
-    done
-  '';
-
-  meta = {
-    description = "System76 Pop GTK+ Theme";
-    homepage = "https://github.com/pop-os/gtk-theme";
-    license = with lib.licenses; [
-      gpl3
-      lgpl21
-      cc-by-sa-40
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3b356111716b..2234af891c6a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1944,6 +1944,7 @@ mapAliases {
   polyml56 = throw "'polyml56' has been deprecated in favor of polyml"; # Added 2026-06-01
   polyml57 = throw "'polyml57' has been deprecated in favor of polyml"; # Added 2026-06-01
   polypane = throw "'polypane' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-25
+  pop-gtk-theme = throw "'pop-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   poppler_utils = throw "'poppler_utils' has been renamed to/replaced by 'poppler-utils'"; # Converted to throw 2025-10-27
   popura = throw "'popura' is abandoned upstream and in nixpkgs and has been removed"; # Added 2026-01-15
   posterazor = throw "posterazor was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
