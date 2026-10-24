From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgdamm: drop
Date: Sat, 24 Oct 2026 15:23:51 +0000
Message-ID: <578352.patch.0421d9774c59@nixpkgs.nixlore.dev>
In-Reply-To: <578352@nixpkgs.nixlore.dev>
References: <578352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578352/commits/0421d9774c5927d99856c67687d4619b4781f69b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been archived upstream:
https://gitlab.gnome.org/Infrastructure/Infrastructure/-/work_items/1577
---
 pkgs/by-name/li/libgdamm/package.nix | 56 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/li/libgdamm/package.nix

diff --git a/pkgs/by-name/li/libgdamm/package.nix b/pkgs/by-name/li/libgdamm/package.nix
deleted file mode 100644
index f9fc5dcda735..000000000000
--- a/pkgs/by-name/li/libgdamm/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  glibmm_2_4,
-  libgda5,
-  libxml2,
-  gnome,
-  mysqlSupport ? false,
-  postgresSupport ? false,
-}:
-
-let
-  gda = libgda5.override {
-    inherit mysqlSupport postgresSupport;
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "libgdamm";
-  version = "4.99.11";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libgdamm/${lib.versions.majorMinor version}/libgdamm-${version}.tar.xz";
-    sha256 = "1fyh15b3f8hmwbswalxk1g4l04yvvybksn5nm7gznn5jl5q010p9";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    glibmm_2_4
-    libxml2
-  ];
-  propagatedBuildInputs = [ gda ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      versionPolicy = "none"; # Should be odd-unstable but stable version has not been released yet.
-    };
-  };
-
-  meta = {
-    description = "C++ bindings for libgda";
-    homepage = "https://www.gnome-db.org/";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.bot-wxt1221 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09b0d7faf637..cf2ab52d1558 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1412,6 +1412,7 @@ mapAliases {
   libFS = libfs; # Added 2026-02-04
   libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
   libgda = throw "'libgda' has been renamed to/replaced by 'libgda5'"; # Converted to throw 2025-10-27
+  libgdamm = throw "'libgdamm' has been removed due to being archived upstream."; # Added 2026-10-24
   libgdata = throw "'libgdata' has been removed due to being archived upstream."; # Added 2026-05-29
   libGDSII = libgdsii; # Added 2026-02-08
   libgestures = throw "'libgestures' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-09
