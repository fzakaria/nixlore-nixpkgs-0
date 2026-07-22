From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/67] plano-theme: remove
Date: Wed, 22 Jul 2026 15:57:47 +0000
Message-ID: <544598.patch.755ad0a777d2@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/755ad0a777d2423f8daface5f4004e32dbe310f9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/pl/plano-theme/package.nix | 48 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/pl/plano-theme/package.nix

diff --git a/pkgs/by-name/pl/plano-theme/package.nix b/pkgs/by-name/pl/plano-theme/package.nix
deleted file mode 100644
index 2176100fa42c..000000000000
--- a/pkgs/by-name/pl/plano-theme/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  gdk-pixbuf,
-  gtk_engines,
-  gtk-engine-murrine,
-  librsvg,
-  sassc,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "plano-theme";
-  version = "4.0";
-
-  src = fetchFromGitHub {
-    owner = "lassekongo83";
-    repo = "plano-theme";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-slGr2nsdKng6zaVDeXWFAWKIxZbcnOLU6RH6wM0293E=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    sassc
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    gtk_engines
-    librsvg
-  ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  meta = {
-    description = "Flat theme for GNOME and Xfce";
-    homepage = "https://github.com/lassekongo83/plano-theme";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4dd8ec1fccc5..c101b9ed8a89 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1919,6 +1919,7 @@ mapAliases {
   pkgsx86_64Darwin = throw "pkgsx86_64Darwin has been removed, as support for the platform has been dropped; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11"; # Added 2026-06-21
   plandex = throw "plandex has been removed, as it is not maintained anymore"; # Added 2026-05-18
   plandex-server = throw "plandex has been removed, as it is not maintained anymore"; # Added 2026-05-18
+  plano-theme = throw "'plano-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   plant-it = throw "plant-it backend was discontinued in september 2025"; # Added 2026-01-30
   plant-it-frontend = throw "plant-it-frontend has been presented as being Android-only since the server-side was discontinued in september 2025"; # Added 2026-01-30
   plasma-applet-volumewin7mixer = throw "'plasma-applet-volumewin7mixer' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
