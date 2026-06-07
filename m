From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] gamehub: drop
Date: Sun, 07 Jun 2026 22:46:35 +0000
Message-ID: <529295.patch.5d191f25c869@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/5d191f25c869b1a9aecf4637ec5234bbb28a90e5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GameHub has been archived upstream since April 2025, and hadn't gotten
commits before that since May 2022. It has been broken in Nixpkgs for
some months due to the webkitgtk 4.0 removal. Other than its init PR, it
has had no changes in Nixpkgs other than treewides, so this seems
compelely fine to drop.
---
 pkgs/by-name/ga/gamehub/package.nix | 70 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/ga/gamehub/package.nix

diff --git a/pkgs/by-name/ga/gamehub/package.nix b/pkgs/by-name/ga/gamehub/package.nix
deleted file mode 100644
index c5f3ede58a80..000000000000
--- a/pkgs/by-name/ga/gamehub/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  vala,
-  pkg-config,
-  desktop-file-utils,
-  glib,
-  gtk3,
-  glib-networking,
-  libgee,
-  libsoup_2_4,
-  json-glib,
-  sqlite,
-  # webkitgtk_4_0,
-  libmanette,
-  libxtst,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "GameHub";
-  version = "0.16.3-2";
-
-  src = fetchFromGitHub {
-    owner = "tkashkin";
-    repo = "GameHub";
-    rev = "${version}-master";
-    hash = "sha256-dBGzXwDO9BvnEIcdfqlGnMzUdBqaVA96Ds0fY6eukes=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    glib-networking
-    gtk3
-    json-glib
-    libgee
-    libmanette
-    libsoup_2_4
-    libxtst
-    sqlite
-    # webkitgtk_4_0
-  ];
-
-  meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
-    homepage = "https://tkashkin.github.io/projects/gamehub";
-    description = "Unified library for all your games";
-    longDescription = ''
-      GameHub is a unified library for all your games. It allows you to store
-      your games from different platforms into one program to make it easier
-      for you to manage your games.
-    '';
-    maintainers = with lib.maintainers; [ pasqui23 ];
-    license = with lib.licenses; [ gpl3Only ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1f299999bb2c..ef29cfa94f57 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -831,6 +831,7 @@ mapAliases {
   g4music = throw "'g4music' has been renamed to/replaced by 'gapless'"; # Converted to throw 2025-10-27
   galene-stt = throw "'galene-stt' has been removed as it is unmaintained and broken"; # Added 2026-01-27
   gamecube-tools = throw "gamecube-tools was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
+  gamehub = throw "'gamehub' has been removed as it was archived upstream and depended on webkitgtk 4.0"; # Added 2026-06-07
   gandi-cli = throw "'gandi-cli' has been removed as it is unmaintained upstream"; # Added 2026-01-11
   garage_0_8 = throw "'garage_0_8' has been removed as it is unmaintained upstream"; # Added 2025-06-23
   garage_0_8_7 = throw "'garage_0_8_7' has been removed as it is unmaintained upstream"; # Added 2025-06-23
