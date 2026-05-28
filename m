From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nocturne: init at 1.2.1
Date: Thu, 28 May 2026 18:50:22 +0000
Message-ID: <525316.patch.4a0df5af55f5@nixpkgs.nixlore.dev>
In-Reply-To: <525316@nixpkgs.nixlore.dev>
References: <525316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525316/commits/4a0df5af55f5d7a0d952c74c56f94b0c1e68d2ce
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |   6 +
 pkgs/by-name/no/nocturne/package.nix | 174 ++++++++++++++-------------
 2 files changed, 98 insertions(+), 82 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0e1a02dadd68..2138036f6544 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20377,6 +20377,12 @@
     email = "martin.n.seller@gmail.com";
     githubId = 18164197;
   };
+  nyxar77 = {
+    name = "nyxar77";
+    github = "nyxar77";
+    email = "nyxar49@gmail.com";
+    githubId = 153492661;
+  };
   nzbr = {
     email = "nixos@nzbr.de";
     github = "nzbr";
diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
index 1f79028abb75..149de25f7c76 100644
--- a/pkgs/by-name/no/nocturne/package.nix
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -2,95 +2,105 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
+  python3,
+  python3Packages,
+  libadwaita,
+  gtk4,
+  glib,
+  glib-networking,
+  gst_all_1,
+  libsecret,
+  blueprint-compiler,
   meson,
   ninja,
-  blueprint-compiler,
-  wrapGAppsHook4,
+  pkg-config,
   gettext,
   desktop-file-utils,
   appstream,
-  glib,
-  glib-networking,
-  pkg-config,
-  cmake,
-  gtk4,
-  python3,
-  python3Packages,
-  libadwaita,
   gobject-introspection,
-  libsecret,
-  gst_all_1,
+  wrapGAppsHook4,
   xdg-user-dirs,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nocturne";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "Jeffser";
-    repo = "Nocturne";
-    tag = finalAttrs.version;
-    hash = "sha256-7B9wtuxfsF6brtLkIEeWII4IvXwdJHnZ1Wr3uLfoqHU=";
+  cmake,
+}: let
+  mpris-server = python3.pkgs.buildPythonPackage {
+    pname = "mpris_server";
+    version = "0.9.1";
+    pyproject = true;
+    src = fetchurl {
+      url = "https://github.com/Jeffser/mpris_server/releases/download/v0.9.1/mpris_server-0.10.0.tar.gz";
+      hash = "sha256-0+nYgTzLLlIWNcW/iAaQtbsoMDF44BqZrq3+6ZGTjnY=";
+    };
+    build-system = with python3.pkgs; [hatchling];
+    propagatedBuildInputs = with python3.pkgs; [pydbus strenum unidecode emoji];
+    doCheck = false;
   };
+in
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "nocturne";
+    version = "1.2.1";
+    src = fetchFromGitHub {
+      owner = "Jeffser";
+      repo = "Nocturne";
+      tag = finalAttrs.version;
+      hash = "sha256-CfrPmpkjcmKMB66kdFL4HqVukaIWAkIzOkwtBqZ65k4=";
+    };
+    __structuredAttrs = true;
+    dontUseCmakeConfigure = true;
+    strictDeps = true;
+    nativeBuildInputs = [
+      meson
+      ninja
+      pkg-config
+      gettext
+      desktop-file-utils
+      appstream
+      blueprint-compiler
+      gobject-introspection
+      wrapGAppsHook4
+      glib
+      cmake
+      gtk4
+      python3
+    ];
+    buildInputs = [
+      libadwaita
+      gtk4
+      glib
+      glib-networking
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gst-plugins-bad
+      libsecret
+    ];
+    pythonDependencies = [
+      python3Packages.pygobject3
+      python3Packages.tinytag
+      python3Packages.requests
+      python3Packages.pillow
+      python3Packages.syncedlyrics
+      python3Packages.colorthief
+      mpris-server
+    ];
+    preFixup = ''
+      gappsWrapperArgs+=(
+        --prefix PATH : ${lib.makeBinPath [xdg-user-dirs]}
+        --prefix PYTHONPATH : ${python3.pkgs.makePythonPath finalAttrs.pythonDependencies}
+      )
+    '';
+    postPatch = ''
+      sed -i '/if get_navidrome_path():/,/set_integration(self)/d' src/integrations/navidrome.py
+      sed -i "s/tag\.artist\.split(';')\[0\] or \"\"/\(tag.artist or ''\).split(';')[0]/" src/integrations/local.py
+    '';
 
-  __structuredAttrs = true;
-
-  dontUseCmakeConfigure = true;
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    meson
-    ninja
-    blueprint-compiler
-    gobject-introspection
-    wrapGAppsHook4
-    gettext # for msgfmt
-    desktop-file-utils # for desktop-file-validate
-    appstream
-    glib
-    pkg-config
-    cmake
-    gtk4
-    python3
-  ];
+    meta = {
+      description = "Adwaita music player for OpenSubsonic servers like Navidrome";
+      homepage = "https://github.com/Jeffser/Nocturne";
+      license = lib.licenses.gpl3Plus;
+      maintainers = with lib.maintainers; [nyxar77 pbsds];
+      mainProgram = "nocturne";
+      platforms = lib.platforms.linux;
+    };
+  })
 
-  buildInputs = [
-    gtk4
-    libadwaita
-    libsecret
-    python3
-    glib-networking
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-  ];
-
-  pythonDependencies = [
-    python3Packages.pygobject3
-    python3Packages.tinytag
-    python3Packages.requests
-    python3Packages.syncedlyrics
-    python3Packages.pycairo
-    python3Packages.colorthief
-    python3Packages.favicon
-    python3Packages.mpris-server
-    python3Packages.pillow
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
-      --prefix PYTHONPATH : ${python3.pkgs.makePythonPath finalAttrs.pythonDependencies}
-    )
-  '';
-
-  meta = {
-    description = "Adwaita Music Player and Library Manager";
-    homepage = "https://jeffser.com/nocturne/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ pbsds ];
-    mainProgram = "nocturne";
-    platforms = lib.platforms.linux;
-  };
-})
