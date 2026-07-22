From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/67] plata-theme: remove
Date: Wed, 22 Jul 2026 15:57:48 +0000
Message-ID: <544598.patch.c634c2d00d62@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/c634c2d00d62c40128f0a27a0aa232cc07205bdc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/pl/plata-theme/package.nix | 109 ------------------------
 pkgs/top-level/aliases.nix              |   1 +
 2 files changed, 1 insertion(+), 109 deletions(-)
 delete mode 100644 pkgs/by-name/pl/plata-theme/package.nix

diff --git a/pkgs/by-name/pl/plata-theme/package.nix b/pkgs/by-name/pl/plata-theme/package.nix
deleted file mode 100644
index fb7d678b14f9..000000000000
--- a/pkgs/by-name/pl/plata-theme/package.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  autoreconfHook,
-  pkg-config,
-  parallel,
-  sassc,
-  inkscape,
-  libxml2,
-  glib,
-  gtk_engines,
-  gtk-engine-murrine,
-  cinnamonSupport ? true,
-  gnomeFlashbackSupport ? true,
-  gnomeShellSupport ? true,
-  openboxSupport ? true,
-  xfceSupport ? true,
-  mateSupport ? true,
-  gtk3,
-  marco,
-  gtkNextSupport ? false,
-  plankSupport ? false,
-  steamSupport ? false,
-  telegramSupport ? false,
-  zip,
-  tweetdeckSupport ? false,
-  selectionColor ? null, # Primary color for 'selected-items' (Default: #3F51B5 = Indigo500)
-  accentColor ? null, # Secondary color for notifications and OSDs (Default: #7986CB = Indigo300)
-  suggestionColor ? null, # Secondary color for 'suggested' buttons (Default: #673AB7 = DPurple500)
-  destructionColor ? null, # Tertiary color for 'destructive' buttons (Default: #F44336 = Red500)
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "plata-theme";
-  version = "0.9.9";
-
-  src = fetchFromGitLab {
-    owner = "tista500";
-    repo = "plata-theme";
-    rev = finalAttrs.version;
-    hash = "sha256-08Xsnef7LU5NFiDC8Jdve9zqFJYbgKX+cl5mhtOmm8c=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    parallel
-    sassc
-    inkscape
-    libxml2
-    glib
-  ]
-  ++ lib.optionals mateSupport [
-    gtk3
-    marco
-  ]
-  ++ lib.optional telegramSupport zip;
-
-  buildInputs = [ gtk_engines ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  postPatch = "patchShebangs .";
-
-  configureFlags =
-    let
-      inherit (lib) enableFeature optional;
-      withOptional = value: feat: optional (value != null) "--with-${feat}=${value}";
-    in
-    [
-      "--enable-parallel"
-      (enableFeature cinnamonSupport "cinnamon")
-      (enableFeature gnomeFlashbackSupport "flashback")
-      (enableFeature gnomeShellSupport "gnome")
-      (enableFeature openboxSupport "openbox")
-      (enableFeature xfceSupport "xfce")
-      (enableFeature mateSupport "mate")
-      (enableFeature gtkNextSupport "gtk_next")
-      (enableFeature plankSupport "plank")
-      (enableFeature steamSupport "airforsteam")
-      (enableFeature telegramSupport "telegram")
-      (enableFeature tweetdeckSupport "tweetdeck")
-    ]
-    ++ (withOptional selectionColor "selection_color")
-    ++ (withOptional accentColor "accent_color")
-    ++ (withOptional suggestionColor "suggestion_color")
-    ++ (withOptional destructionColor "destruction_color");
-
-  postInstall = ''
-    for dest in $out/share/gtksourceview-{3.0,4}/styles; do
-      mkdir -p $dest
-      cp $out/share/themes/Plata-{Noir,Lumine}/gtksourceview/*.xml $dest
-    done
-  '';
-
-  meta = {
-    description = "GTK theme based on Material Design Refresh";
-    homepage = "https://gitlab.com/tista500/plata-theme";
-    license = with lib.licenses; [
-      gpl2Plus
-      cc-by-sa-40
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ tadfisher ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c101b9ed8a89..3b356111716b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1924,6 +1924,7 @@ mapAliases {
   plant-it-frontend = throw "plant-it-frontend has been presented as being Android-only since the server-side was discontinued in september 2025"; # Added 2026-01-30
   plasma-applet-volumewin7mixer = throw "'plasma-applet-volumewin7mixer' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   plasma-theme-switcher = throw "'plasma-theme-switcher' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  plata-theme = throw "'plata-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   platformioPackages.platformio-chrootenv = platformio-chrootenv; # Added 2025-09-04
   platformioPackages.platformio-core = platformio-core; # Added 2025-09-04
   playbar2 = throw "'playbar2' has been removed, as Plasma 5 has reached end of life."; # Added 2026-05-01
