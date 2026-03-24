From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gepetto-viewer-corba: drop
Date: Tue, 24 Mar 2026 13:23:04 +0000
Message-ID: <503051.patch.c8dd8a3cbca5@nixpkgs.nixlore.dev>
In-Reply-To: <503051@nixpkgs.nixlore.dev>
References: <503051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503051/commits/c8dd8a3cbca55f26df853c311a85dd0e39793362
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ge/gepetto-viewer-corba/package.nix       | 62 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 --
 4 files changed, 2 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/ge/gepetto-viewer-corba/package.nix

diff --git a/pkgs/by-name/ge/gepetto-viewer-corba/package.nix b/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
deleted file mode 100644
index 89b8d0038123..000000000000
--- a/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  boost,
-  cmake,
-  doxygen,
-  fetchFromGitHub,
-  fontconfig,
-  gepetto-viewer,
-  lib,
-  pkg-config,
-  python3Packages,
-  libsForQt5,
-  stdenv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gepetto-viewer-corba";
-  version = "6.0.0";
-
-  src = fetchFromGitHub {
-    owner = "gepetto";
-    repo = "gepetto-viewer-corba";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-+rt6eDlNk3CEC5AsOBJgFEAIqKnM7wxRofyd44H6TUw=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  buildInputs = [ libsForQt5.qtbase ];
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    libsForQt5.wrapQtAppsHook
-    pkg-config
-    python3Packages.omniorb
-  ];
-
-  propagatedBuildInputs = [
-    python3Packages.boost
-    python3Packages.gepetto-viewer
-    python3Packages.omniorbpy
-  ];
-
-  doCheck = true;
-
-  # Fontconfig error: Cannot load default config file: No such file: (null)
-  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
-
-  # Fontconfig error: No writable cache directories
-  preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
-
-  meta = {
-    homepage = "https://github.com/gepetto/gepetto-viewer-corba";
-    description = "CORBA client/server for gepetto-viewer";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.nim65s ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7dda3774db9b..218ca79c5952 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -944,6 +944,7 @@ mapAliases {
   gencfsm = throw "'gnecfsm' has been removed as it depends on encfs, which depends on the deprecated fuse2"; # Added 2026-05-05
   gensgs = throw "gensgs has been removed as it was unmaintained, abandoned upstream since 2009 and relied on gtk2"; # Added 2025-10-29
   geos_3_9 = throw "geos_3_9 has been removed from nixpkgs. Please use a more recent 'geos' instead."; # Added 2025-09-21
+  gepetto-viewer-corba = throw "'gepetto-viewer-corba' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gfie = throw "'gfie' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   gfn-electron = throw "gfn-electron has been removed from Nixpkgs as it's abandoned upstream"; # Added 2025-11-05
   gfortran9 = throw "gfortran9 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7e4784f3716c..c2d715adcb3b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -280,6 +280,7 @@ mapAliases {
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
   gepetto-gui = throw "'gepetto-gui' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
+  gepetto-viewer-corba = throw "'gepetto-viewer-corba' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   ghidra-bridge = throw "'ghidra-bridge' has been removed as it was unmaintained upstream"; # Added 2026-04-05
   github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'"; # Converted to throw 2025-10-29
   GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39259e15b6c4..83744094e74d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6735,10 +6735,6 @@ self: super: with self; {
 
   gepetto-viewer = toPythonModule (pkgs.gepetto-viewer.override { python3Packages = self; });
 
-  gepetto-viewer-corba = toPythonModule (
-    pkgs.gepetto-viewer-corba.override { python3Packages = self; }
-  );
-
   gerbonara = callPackage ../development/python-modules/gerbonara { };
 
   get-video-properties = callPackage ../development/python-modules/get-video-properties { };
