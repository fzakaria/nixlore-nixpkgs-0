From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cog: drop
Date: Wed, 08 Oct 2025 21:37:38 +0000
Message-ID: <450076.patch.b737d1fcdf35@nixpkgs.nixlore.dev>
In-Reply-To: <450076@nixpkgs.nixlore.dev>
References: <450076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450076/commits/b737d1fcdf350b68dda0a602936b55c47b878ec9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teh packaged version depends on insecure `libsoup_2_4` and nobody has bothered to update it in ages.
---
 pkgs/by-name/co/cog/package.nix | 77 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/co/cog/package.nix

diff --git a/pkgs/by-name/co/cog/package.nix b/pkgs/by-name/co/cog/package.nix
deleted file mode 100644
index 1dcef0357088..000000000000
--- a/pkgs/by-name/co/cog/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wayland,
-  wayland-protocols,
-  libwpe,
-  libwpe-fdo,
-  glib-networking,
-  webkitgtk_4_0,
-  makeWrapper,
-  wrapGAppsHook3,
-  adwaita-icon-theme,
-  gdk-pixbuf,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cog";
-  version = "0.8.1";
-
-  src = fetchFromGitHub {
-    owner = "igalia";
-    repo = "cog";
-    rev = "v${version}";
-    sha256 = "sha256-eF7rvOjZntcMmn622342yqfp4ksZ6R/FFBT36bYCViE=";
-  };
-
-  buildInputs = [
-    wayland-protocols
-    wayland
-    libwpe
-    libwpe-fdo
-    webkitgtk_4_0
-    glib-networking
-    gdk-pixbuf
-    adwaita-icon-theme
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wayland
-    makeWrapper
-    wrapGAppsHook3
-  ];
-
-  depsBuildsBuild = [
-    pkg-config
-  ];
-
-  cmakeFlags = [
-    "-DCOG_USE_WEBKITGTK=ON"
-  ];
-
-  # https://github.com/Igalia/cog/issues/438
-  postPatch = ''
-    substituteInPlace core/cogcore.pc.in \
-      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
-  '';
-
-  # not ideal, see https://github.com/WebPlatformForEmbedded/libwpe/issues/59
-  preFixup = ''
-    wrapProgram $out/bin/cog \
-      --prefix LD_LIBRARY_PATH : ${libwpe-fdo}/lib
-  '';
-
-  meta = with lib; {
-    description = "Small single “window” launcher for the WebKit WPE port";
-    homepage = "https://github.com/Igalia/cog";
-    mainProgram = "cog";
-    license = licenses.mit;
-    maintainers = [ maintainers.matthewbauer ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4076bacec858..1cc37aed38f6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -652,6 +652,7 @@ mapAliases {
   code-browser-gtk = throw "'code-browser-gtk' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-qt = throw "'code-browser-qt' has been removed, as it was broken since 22.11"; # Added 2025-08-22
+  cog = throw "'cog' has been removed as it depends on unmaintained libraries"; # Added 2025-10-08
   collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Addd 2025-08-08
   colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   colorpicker = throw "'colorpicker' has been removed due to lack of maintenance upstream. Consider using 'xcolor', 'gcolor3', 'eyedropper' or 'gpick' instead"; # Added 2024-10-19
