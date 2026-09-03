From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nemiver: drop
Date: Thu, 03 Sep 2026 13:14:08 +0000
Message-ID: <559526.patch.28dab148c323@nixpkgs.nixlore.dev>
In-Reply-To: <559526@nixpkgs.nixlore.dev>
References: <559526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559526/commits/28dab148c3231cb4e3d631582a6c1ec023c9afb3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nemiver is part of the gnome archive: https://gitlab.gnome.org/Archive/nemiver.
its last commit was january 2020, and the last substantial code change
seems to be circa 2017.
---
 pkgs/by-name/ne/nemiver/package.nix | 91 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 91 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nemiver/package.nix

diff --git a/pkgs/by-name/ne/nemiver/package.nix b/pkgs/by-name/ne/nemiver/package.nix
deleted file mode 100644
index 4975ad809fc1..000000000000
--- a/pkgs/by-name/ne/nemiver/package.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  gnome,
-  gtk3,
-  libxml2,
-  intltool,
-  itstool,
-  gdb,
-  boost,
-  sqlite,
-  libgtop,
-  glibmm,
-  gtkmm3,
-  vte,
-  gtksourceview,
-  gsettings-desktop-schemas,
-  gtksourceviewmm,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nemiver";
-  version = "0.9.6";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/nemiver/${lib.versions.majorMinor finalAttrs.version}/nemiver-${finalAttrs.version}.tar.xz";
-    sha256 = "85ab8cf6c4f83262f441cb0952a6147d075c3c53d0687389a3555e946b694ef2";
-  };
-
-  nativeBuildInputs = [
-    libxml2
-    intltool
-    itstool
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    gdb
-    boost
-    sqlite
-    libgtop
-    glibmm
-    gtkmm3
-    vte
-    gtksourceview
-    gtksourceviewmm
-    gsettings-desktop-schemas
-  ];
-
-  patches = [
-    # build fixes
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/Archive/nemiver/-/commit/e0e42221ceb77d88be64fac1c09792dc5c9e2f43.patch";
-      sha256 = "1g0ixll6yqfj6ysf50p0c7nmh3lgmb6ds15703q7ibnw7dyidvj8";
-    })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/Archive/nemiver/-/commit/7005393a8c4d914eac9705e7f47818d0f4de3578.patch";
-      sha256 = "1mxb1sdqdj7dm204gja8cdygx8579bjriqqbb7cna9rj0m9c8pjg";
-    })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/Archive/nemiver/-/commit/262cf9657f9c2727a816972b348692adcc666008.patch";
-      sha256 = "03jv6z54b8nzvplplapk4aj206zl1gvnv6iz0mad19g6yvfbw7a7";
-    })
-  ];
-
-  configureFlags = [
-    "--enable-gsettings"
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "nemiver";
-      versionPolicy = "none";
-    };
-  };
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/Archive/nemiver";
-    description = "Easy to use standalone C/C++ debugger";
-    mainProgram = "nemiver";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.juliendehos ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..2a27a4a058a7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1747,6 +1747,7 @@ mapAliases {
   near-cli = throw "'near-cli' has been removed as upstream has deprecated it and archived the source code repo"; # Added 2025-11-10
   neardal = throw "neardal has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
   nekoray = lib.warnOnInstantiate "nekoray has been renamed to throne" throne; # Added 2025-11-10
+  nemiver = throw "'nemiver' has been removed due to being archived upstream."; # Added 2026-09-03
   neo4j-desktop = throw "neo4j-desktop has been removed as it was out-of-date"; # Added 2025-11-01
   neocities-cli = throw "'neocities-cli' has been renamed to/replaced by 'neocities'"; # Converted to throw 2025-10-27
   neofetch = throw "'neofetch' has been removed because it was unmaintained upstream. Consider using the updated fork 'neowofetch' provided by the 'hyfetch' package or the alternative 'fastfetch' instead."; # Added 2026-03-02
