From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] notes-up: drop
Date: Wed, 08 Oct 2025 23:34:11 +0000
Message-ID: <450115.patch.e051f3131e34@nixpkgs.nixlore.dev>
In-Reply-To: <450115@nixpkgs.nixlore.dev>
References: <450115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450115/commits/e051f3131e345f4b81a7983d27b476fcc19cd4ca
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notes-up/package.nix | 74 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/no/notes-up/package.nix

diff --git a/pkgs/by-name/no/notes-up/package.nix b/pkgs/by-name/no/notes-up/package.nix
deleted file mode 100644
index 291ad6f6681d..000000000000
--- a/pkgs/by-name/no/notes-up/package.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-  desktop-file-utils,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  vala,
-  wrapGAppsHook3,
-  discount,
-  glib,
-  gtk3,
-  gtksourceview4,
-  gtkspell3,
-  libgee,
-  pantheon,
-  sqlite,
-  webkitgtk_4_0,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "notes-up";
-  version = "2.0.6";
-
-  src = fetchFromGitHub {
-    owner = "Philip-Scott";
-    repo = "Notes-up";
-    rev = version;
-    sha256 = "sha256-t9BCtdWd2JLrKTcmri1Lgl5RLBYD2xWCtMxoVXz0XPk=";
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
-    discount
-    glib
-    gtk3
-    gtksourceview4
-    gtkspell3
-    libgee
-    pantheon.granite
-    sqlite
-    webkitgtk_4_0
-  ];
-
-  postPatch = ''
-    chmod +x meson/post_install.py
-    patchShebangs meson/post_install.py
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Markdown notes editor and manager designed for elementary OS";
-    homepage = "https://github.com/Philip-Scott/Notes-up";
-    license = licenses.gpl2Only;
-    teams = [ teams.pantheon ];
-    platforms = platforms.linux;
-    mainProgram = "com.github.philip_scott.notes-up";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6fa74f0f033d..ab3f928d9681 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1797,6 +1797,7 @@ mapAliases {
   };
   nettools = net-tools; # Added 2025-06-11
   newt-go = fosrl-newt; # Added 2025-06-24
+  notes-up = throw "'notes-up' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   notify-sharp = throw "'notify-sharp' has been removed as it was unmaintained and depends on deprecated dbus-sharp versions"; # Added 2025-08-25
   nextcloud30 = throw ''
     Nextcloud v30 has been removed from `nixpkgs` as the support for is dropped
