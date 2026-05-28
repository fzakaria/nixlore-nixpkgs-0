From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nocturne: init at 1.2.1 --fmt
Date: Thu, 28 May 2026 18:50:23 +0000
Message-ID: <525316.patch.e334d051a36b@nixpkgs.nixlore.dev>
In-Reply-To: <525316@nixpkgs.nixlore.dev>
References: <525316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525316/commits/e334d051a36b1bb83fd5a8389685861131804883
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/nocturne/disable-navidrome-setup.patch |  14 ++
 pkgs/by-name/no/nocturne/package.nix          | 144 +++++++++---------
 2 files changed, 89 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/no/nocturne/disable-navidrome-setup.patch

diff --git a/pkgs/by-name/no/nocturne/disable-navidrome-setup.patch b/pkgs/by-name/no/nocturne/disable-navidrome-setup.patch
new file mode 100644
index 000000000000..cb21fa39db22
--- /dev/null
+++ b/pkgs/by-name/no/nocturne/disable-navidrome-setup.patch
@@ -0,0 +1,14 @@
+--- a/src/integrations/navidrome.py
++++ b/src/integrations/navidrome.py
+@@ -556,11 +556,6 @@
+     process = None
+ 
+     def check_if_ready(self, row) -> bool:
+-        if get_navidrome_path():
+-            return True
+-        else:
+-            row.get_root().main_stack.set_visible_child_name('setup')
+-            row.get_root().main_stack.get_child_by_name('setup').set_integration(self)
+         return False
+ 
+     def start_instance(self) -> bool:
diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
index 149de25f7c76..3892d851061e 100644
--- a/pkgs/by-name/no/nocturne/package.nix
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -22,7 +22,8 @@
   wrapGAppsHook4,
   xdg-user-dirs,
   cmake,
-}: let
+}:
+let
   mpris-server = python3.pkgs.buildPythonPackage {
     pname = "mpris_server";
     version = "0.9.1";
@@ -31,76 +32,81 @@
       url = "https://github.com/Jeffser/mpris_server/releases/download/v0.9.1/mpris_server-0.10.0.tar.gz";
       hash = "sha256-0+nYgTzLLlIWNcW/iAaQtbsoMDF44BqZrq3+6ZGTjnY=";
     };
-    build-system = with python3.pkgs; [hatchling];
-    propagatedBuildInputs = with python3.pkgs; [pydbus strenum unidecode emoji];
+    build-system = with python3.pkgs; [ hatchling ];
+    propagatedBuildInputs = with python3.pkgs; [
+      pydbus
+      strenum
+      unidecode
+      emoji
+    ];
     doCheck = false;
   };
 in
-  stdenv.mkDerivation (finalAttrs: {
-    pname = "nocturne";
-    version = "1.2.1";
-    src = fetchFromGitHub {
-      owner = "Jeffser";
-      repo = "Nocturne";
-      tag = finalAttrs.version;
-      hash = "sha256-CfrPmpkjcmKMB66kdFL4HqVukaIWAkIzOkwtBqZ65k4=";
-    };
-    __structuredAttrs = true;
-    dontUseCmakeConfigure = true;
-    strictDeps = true;
-    nativeBuildInputs = [
-      meson
-      ninja
-      pkg-config
-      gettext
-      desktop-file-utils
-      appstream
-      blueprint-compiler
-      gobject-introspection
-      wrapGAppsHook4
-      glib
-      cmake
-      gtk4
-      python3
-    ];
-    buildInputs = [
-      libadwaita
-      gtk4
-      glib
-      glib-networking
-      gst_all_1.gstreamer
-      gst_all_1.gst-plugins-base
-      gst_all_1.gst-plugins-good
-      gst_all_1.gst-plugins-bad
-      libsecret
-    ];
-    pythonDependencies = [
-      python3Packages.pygobject3
-      python3Packages.tinytag
-      python3Packages.requests
-      python3Packages.pillow
-      python3Packages.syncedlyrics
-      python3Packages.colorthief
-      mpris-server
-    ];
-    preFixup = ''
-      gappsWrapperArgs+=(
-        --prefix PATH : ${lib.makeBinPath [xdg-user-dirs]}
-        --prefix PYTHONPATH : ${python3.pkgs.makePythonPath finalAttrs.pythonDependencies}
-      )
-    '';
-    postPatch = ''
-      sed -i '/if get_navidrome_path():/,/set_integration(self)/d' src/integrations/navidrome.py
-      sed -i "s/tag\.artist\.split(';')\[0\] or \"\"/\(tag.artist or ''\).split(';')[0]/" src/integrations/local.py
-    '';
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nocturne";
+  version = "1.2.1";
+  src = fetchFromGitHub {
+    owner = "Jeffser";
+    repo = "Nocturne";
+    tag = finalAttrs.version;
+    hash = "sha256-CfrPmpkjcmKMB66kdFL4HqVukaIWAkIzOkwtBqZ65k4=";
+  };
+  __structuredAttrs = true;
+  dontUseCmakeConfigure = true;
+  strictDeps = true;
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    desktop-file-utils
+    appstream
+    blueprint-compiler
+    gobject-introspection
+    wrapGAppsHook4
+    glib
+    cmake
+    gtk4
+    python3
+  ];
+  buildInputs = [
+    libadwaita
+    gtk4
+    glib
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    libsecret
+  ];
+  pythonDependencies = [
+    python3Packages.pygobject3
+    python3Packages.tinytag
+    python3Packages.requests
+    python3Packages.pillow
+    python3Packages.syncedlyrics
+    python3Packages.colorthief
+    mpris-server
+  ];
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
+      --prefix PYTHONPATH : ${python3.pkgs.makePythonPath finalAttrs.pythonDependencies}
+    )
+  '';
 
-    meta = {
-      description = "Adwaita music player for OpenSubsonic servers like Navidrome";
-      homepage = "https://github.com/Jeffser/Nocturne";
-      license = lib.licenses.gpl3Plus;
-      maintainers = with lib.maintainers; [nyxar77 pbsds];
-      mainProgram = "nocturne";
-      platforms = lib.platforms.linux;
-    };
-  })
+  patches = [ ./disable-navidrome-setup.patch ];
 
+  meta = {
+    description = "Adwaita music player for OpenSubsonic servers like Navidrome";
+    homepage = "https://github.com/Jeffser/Nocturne";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      nyxar77
+      pbsds
+    ];
+    mainProgram = "nocturne";
+    platforms = lib.platforms.linux;
+  };
+})
