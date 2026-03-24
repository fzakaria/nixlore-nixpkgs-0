From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] osgqt: drop
Date: Tue, 24 Mar 2026 13:23:06 +0000
Message-ID: <503051.patch.e37b7e7c14e6@nixpkgs.nixlore.dev>
In-Reply-To: <503051@nixpkgs.nixlore.dev>
References: <503051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503051/commits/e37b7e7c14e6a65ce2005808f9cd026979aefa30
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osgqt/package.nix | 45 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/os/osgqt/package.nix

diff --git a/pkgs/by-name/os/osgqt/package.nix b/pkgs/by-name/os/osgqt/package.nix
deleted file mode 100644
index bb6277c1cb8e..000000000000
--- a/pkgs/by-name/os/osgqt/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  cmake,
-  fetchFromGitHub,
-  lib,
-  libsForQt5,
-  openscenegraph,
-  stdenv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "osgQt";
-  version = "3.5.7-unstable-2025-10-08";
-
-  src = fetchFromGitHub {
-    owner = "openscenegraph";
-    repo = "osgQt";
-    rev = "effd111b747d786d4937de93973188a48eee3412";
-    hash = "sha256-+rjy2a266p755Mbfk6jRApiERpOL8axHklK0cYokX40=";
-  };
-
-  buildInputs = [ libsForQt5.qtbase ];
-
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  propagatedBuildInputs = [ openscenegraph ];
-
-  cmakeFlags = [
-    "-DDESIRED_QT_VERSION=5"
-    "-DOpenGL_GL_PREFERENCE=GLVND"
-  ];
-
-  meta = {
-    description = "Qt bindings for OpenSceneGraph";
-    homepage = "https://github.com/openscenegraph/osgQt";
-    license = with lib.licenses; [
-      lgpl21Only
-      wxWindowsException31
-    ];
-    maintainers = [ lib.maintainers.nim65s ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7b96af6fea29..58db6ce35cde 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1887,6 +1887,7 @@ mapAliases {
   orogene = throw "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"; # Added 2025-10-24
   ortp = throw "'ortp' has been moved to 'linphonePackages.ortp'"; # Added 2025-09-20
   OSCAR = throw "'OSCAR' has been renamed to/replaced by 'oscar'"; # Converted to throw 2025-10-27
+  osgqt = throw "'gepetto-viewer' has been removed, as authors and most users moved to viser"; # Added 2026-08-15
   osl = openshadinglanguage; # Added 2026-01-04
   osm2xmap = throw "osm2xmap has been removed, as it is unmaintained upstream and depended on old dependencies with broken builds"; # Added 2025-09-16
   osmtogeojson = throw "'osmtogeojson' has been removed as it was unmaintained upstream"; # Added 2026-02-22
