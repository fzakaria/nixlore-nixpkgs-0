From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] fondo: drop
Date: Sun, 07 Jun 2026 22:46:34 +0000
Message-ID: <529295.patch.f64a00248956@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/f64a00248956c38fc3c57f13c175bfb39f2a5ec6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fondo has not been updated upstream since September 2021. It has a hard
dependency on libsoup 2.4, so as we remove libsoup_2_4, we drop this as
well.
---
 pkgs/by-name/fo/fondo/package.nix | 72 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/fo/fondo/package.nix

diff --git a/pkgs/by-name/fo/fondo/package.nix b/pkgs/by-name/fo/fondo/package.nix
deleted file mode 100644
index 3a917d067515..000000000000
--- a/pkgs/by-name/fo/fondo/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-  pantheon,
-  vala,
-  pkg-config,
-  meson,
-  ninja,
-  python3,
-  glib,
-  gsettings-desktop-schemas,
-  gtk3,
-  libgee,
-  libhandy,
-  libsoup_2_4,
-  json-glib,
-  glib-networking,
-  desktop-file-utils,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fondo";
-  version = "1.6.1";
-
-  src = fetchFromGitHub {
-    owner = "calo001";
-    repo = "fondo";
-    rev = version;
-    sha256 = "sha256-JiDbkVs+EZRWRohSiuh8xFFgEhbnMYZfnZtz5Z4Wdb0=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    glib-networking
-    gsettings-desktop-schemas
-    gtk3
-    json-glib
-    libgee
-    libhandy
-    libsoup_2_4
-    pantheon.granite
-  ];
-
-  postPatch = ''
-    chmod +x meson/post_install.py
-    patchShebangs meson/post_install.py
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/calo001/fondo";
-    description = "Find the most beautiful wallpapers for your desktop";
-    license = lib.licenses.agpl3Plus;
-    teams = [ lib.teams.pantheon ];
-    platforms = lib.platforms.linux;
-    mainProgram = "com.github.calo001.fondo";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9fddc9782561..1f299999bb2c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -764,6 +764,7 @@ mapAliases {
   flutter327 = throw "flutter327 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
   fmsynth = throw "'fmsynth' has been removed as it was broken and unmaintained both upstream and in nixpkgs."; # Added 2025-09-01
   follow = warnAlias "follow has been renamed to folo" folo; # Added 2025-05-18
+  fondo = throw "'fondo' has been removed as it was unmaintained upstream and depended on libsoup 2.4"; # Added 2026-06-07
   fontadobe75dpi = font-adobe-75dpi; # Added 2026-01-19
   fontadobe100dpi = font-adobe-100dpi; # Added 2026-02-04
   fontadobeutopia75dpi = font-adobe-utopia-75dpi; # Added 2026-01-19
