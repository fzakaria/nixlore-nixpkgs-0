From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-nettool: drop
Date: Tue, 11 Aug 2026 15:21:27 +0000
Message-ID: <551530.patch.cd967b5c892d@nixpkgs.nixlore.dev>
In-Reply-To: <551530@nixpkgs.nixlore.dev>
References: <551530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551530/commits/cd967b5c892df8cae58a29b9ae804c4d59c88d3d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was archived upstream [1].

[1] https://gitlab.gnome.org/Archive/gnome-nettool
---
 pkgs/by-name/gn/gnome-nettool/package.nix | 87 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 87 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnome-nettool/package.nix

diff --git a/pkgs/by-name/gn/gnome-nettool/package.nix b/pkgs/by-name/gn/gnome-nettool/package.nix
deleted file mode 100644
index a8b0c0d6e640..000000000000
--- a/pkgs/by-name/gn/gnome-nettool/package.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  desktop-file-utils,
-  itstool,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libgtop,
-  dnsutils,
-  iputils,
-  nmap,
-  inetutils,
-  gnome,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-nettool";
-  version = "42.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-nettool/${lib.versions.major finalAttrs.version}/gnome-nettool-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pU8p7vIDiu5pVRyLGcpPdY5eueIJCkvGtWM9/wGIdR8=";
-  };
-
-  patches = [
-    # Fix build with meson 0.61
-    # https://gitlab.gnome.org/GNOME/gnome-nettool/-/merge_requests/3
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-nettool/-/commit/1124c3e1fdb8472d30b7636500229aa16cdc1244.patch";
-      hash = "sha256-fbpfL8Xb1GsadpQzAdmu8FSPs++bsGCVdcwnzQWttGY=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    itstool
-    meson
-    ninja
-    pkg-config
-    python3
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libgtop
-  ];
-
-  postPatch = ''
-    chmod +x postinstall.py
-    patchShebangs postinstall.py
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${
-        lib.makeBinPath [
-          dnsutils # for dig
-          iputils # for ping
-          nmap # for nmap
-          inetutils # for ping6, traceroute, whois
-        ]
-      }"
-    )
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript { packageName = "gnome-nettool"; };
-  };
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-nettool";
-    description = "Collection of networking tools";
-    mainProgram = "gnome-nettool";
-    teams = [ lib.teams.gnome ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 908f587c7b87..fd31e1619180 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1011,6 +1011,7 @@ mapAliases {
   gnome-bluetooth_1_0 = throw "'gnome-bluetooth_1_0' has been removed as it is unmaintained upstream"; # Added 2026-03-09
   gnome-firmware-updater = throw "'gnome-firmware-updater' has been renamed to/replaced by 'gnome-firmware'"; # Converted to throw 2025-10-27
   gnome-icon-theme = throw "'gnome-icon-theme' has been removed because it is unmaintained upstream and depends on GTK 2."; # Added 2026-07-22
+  gnome-nettool = throw "'gnome-nettool' has been removed as it was archived upstream"; # Added 2026-08-11
   gnome-passwordsafe = throw "'gnome-passwordsafe' has been renamed to/replaced by 'gnome-secrets'"; # Converted to throw 2025-10-27
   gnome-recipes = throw "'gnome-recipes' has been removed due to lack of upstream maintenance and dependency on insecure libraries"; # Added 2025-09-06
   gnome-resources = throw "'gnome-resources' has been renamed to/replaced by 'resources'"; # Converted to throw 2025-10-27
