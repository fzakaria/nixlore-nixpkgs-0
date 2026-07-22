From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/67] yaru-theme: remove
Date: Wed, 22 Jul 2026 15:58:05 +0000
Message-ID: <544598.patch.399153218eaf@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/399153218eaf897c6f286327ad91d8faddae5699
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/ya/yaru-theme/package.nix | 63 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/ya/yaru-theme/package.nix

diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
deleted file mode 100644
index 9474dfbdde83..000000000000
--- a/pkgs/by-name/ya/yaru-theme/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  sassc,
-  pkg-config,
-  glib,
-  ninja,
-  python3,
-  gtk3,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  humanity-icon-theme,
-  hicolor-icon-theme,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "yaru";
-  version = "25.10.3";
-
-  src = fetchFromGitHub {
-    owner = "ubuntu";
-    repo = "yaru";
-    rev = finalAttrs.version;
-    hash = "sha256-3cSVPObfmr62S6yTD2c8AO3s7lxb9KFVuYSydTIJ1jE=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    sassc
-    pkg-config
-    glib
-    ninja
-    python3
-  ];
-  buildInputs = [
-    gtk3
-    gnome-themes-extra
-  ];
-  propagatedBuildInputs = [
-    humanity-icon-theme
-    hicolor-icon-theme
-  ];
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  dontDropIconThemeCache = true;
-
-  postPatch = "patchShebangs .";
-
-  meta = {
-    description = "Ubuntu community theme 'yaru' - default Ubuntu theme since 18.10";
-    homepage = "https://github.com/ubuntu/yaru";
-    license = with lib.licenses; [
-      cc-by-sa-40
-      gpl3Plus
-      lgpl21Only
-      lgpl3Only
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ moni ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 61e5b029f048..17871193af70 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2907,6 +2907,7 @@ mapAliases {
   yarGen = warnAlias "'yarGen' has been renamed to 'yargen'" yargen; # Added 2026-02-12
   yarn2nix = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   yarn2nix-moretea = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
+  yaru-theme = throw "'yaru-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   yeahwm = throw "'yeahwm' has been removed, as it was broken and unmaintained upstream."; # Added 2025-06-12
   yojimbo = throw "'yojimbo' has been removed as it used an EOL TLS library and was broken."; # Added 2026-05-06
   yosys-synlig = throw "yosys-synlig has been removed because it is unmaintained upstream and incompatible with current Yosys versions."; # Added 2026-01-06
