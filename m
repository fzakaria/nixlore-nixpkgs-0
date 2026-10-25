From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libgda6: drop
Date: Sun, 25 Oct 2026 16:14:17 +0000
Message-ID: <578874.patch.dee4cfe0857f@nixpkgs.nixlore.dev>
In-Reply-To: <578874@nixpkgs.nixlore.dev>
References: <578874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578874/commits/dee4cfe0857f2eebfee9d17cc2afcde723612820
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libgda project has been effectively unmaintained upstream since
December 2023 [1], which I find problematic for a database client
library.

[1] https://gitlab.gnome.org/GNOME/libgda/-/commits/master
---
 pkgs/by-name/li/libgda6/package.nix | 119 ----------------------------
 pkgs/top-level/aliases.nix          |   1 +
 2 files changed, 1 insertion(+), 119 deletions(-)
 delete mode 100644 pkgs/by-name/li/libgda6/package.nix

diff --git a/pkgs/by-name/li/libgda6/package.nix b/pkgs/by-name/li/libgda6/package.nix
deleted file mode 100644
index 4d13317c8111..000000000000
--- a/pkgs/by-name/li/libgda6/package.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  intltool,
-  meson,
-  ninja,
-  itstool,
-  libxml2,
-  python3,
-  gtk3,
-  json-glib,
-  isocodes,
-  openssl,
-  gnome,
-  gobject-introspection,
-  vala,
-  libgee,
-  sqlite,
-  gtk-doc,
-  yelp-tools,
-  mysqlSupport ? false,
-  libmysqlclient ? null,
-  postgresSupport ? false,
-  libpq ? null,
-}:
-
-assert mysqlSupport -> libmysqlclient != null;
-assert postgresSupport -> libpq != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libgda";
-  version = "6.0.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libgda/${lib.versions.majorMinor finalAttrs.version}/libgda-${finalAttrs.version}.tar.xz";
-    sha256 = "0w564z7krgjk19r39mi5qn4kggpdg9ggbyn9pb4aavb61r14npwr";
-  };
-
-  patches = [
-    # Fix undefined behavior
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/libgda/-/commit/657b2f8497da907559a6769c5b1d2d7b5bd40688.patch";
-      sha256 = "Qx4S9KQsTAr4M0QJi0Xr5kKuHSp4NwZJHoRPYyxIyTk=";
-    })
-
-    # Fix building vapi
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/libgda/-/commit/57f618a3b2a3758ee3dcbf9bbdc566122dd8566d.patch";
-      sha256 = "pyfymUd61m1kHaGyMbUQMma+szB8mlqGWwcFBBQawf8=";
-    })
-
-    (fetchpatch {
-      name = "CVE-2021-39359.patch";
-      url = "https://gitlab.gnome.org/GNOME/libgda/-/commit/bebdffb4de586fb43fd07ac549121f4b22f6812d.patch";
-      sha256 = "sha256-UjHP1nhb5n6TOdaMdQeE2s828T4wv/0ycG3FAk+I1QA=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    meson
-    ninja
-    itstool
-    libxml2
-    python3
-    gobject-introspection
-    vala
-    gtk-doc
-    yelp-tools
-  ];
-
-  buildInputs = [
-    gtk3
-    json-glib
-    isocodes
-    openssl
-    libgee
-    sqlite
-  ]
-  ++ lib.optionals mysqlSupport [
-    libmysqlclient
-  ]
-  ++ lib.optionals postgresSupport [
-    libpq
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
-
-  postPatch = ''
-    patchShebangs \
-      providers/raw_spec.py \
-      providers/mysql/gen_bin.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libgda";
-      attrPath = "libgda6";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "Database access library";
-    homepage = "https://www.gnome-db.org/";
-    license = with lib.licenses; [
-      # library
-      lgpl2Plus
-      # CLI tools
-      gpl2Plus
-    ];
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4e71fbd1b29f..199fa1718531 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1479,6 +1479,7 @@ mapAliases {
   libFS = libfs; # Added 2026-02-04
   libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
   libgda5 = throw "'libgda5' has been removed as it was unmaintained upstream, which is problematic for a database client library"; # Added 2026-10-25
+  libgda6 = throw "'libgda6' has been removed as it was unmaintained upstream, which is problematic for a database client library"; # Added 2026-10-25
   libgda = throw "'libgda' has been renamed to/replaced by 'libgda5'"; # Converted to throw 2025-10-27
   libgdamm = throw "'libgdamm' has been removed due to being archived upstream."; # Added 2026-10-24
   libgdata = throw "'libgdata' has been removed due to being archived upstream."; # Added 2026-05-29
