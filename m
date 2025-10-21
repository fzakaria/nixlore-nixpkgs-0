From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] pithos: move to by-name/
Date: Tue, 21 Oct 2025 00:10:46 +0000
Message-ID: <454032.patch.f4be23dfcc23@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/f4be23dfcc236585a1ee1b8824a81042c7aa9047
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pithos/default.nix | 77 ----------------------
 pkgs/by-name/pi/pithos/package.nix         | 77 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 77 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/audio/pithos/default.nix
 create mode 100644 pkgs/by-name/pi/pithos/package.nix

diff --git a/pkgs/applications/audio/pithos/default.nix b/pkgs/applications/audio/pithos/default.nix
deleted file mode 100644
index 1cf887ab07cd..000000000000
--- a/pkgs/applications/audio/pithos/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  appstream-glib,
-  glib,
-  wrapGAppsHook3,
-  pythonPackages,
-  gtk3,
-  adwaita-icon-theme,
-  gobject-introspection,
-  libnotify,
-  libsecret,
-  gst_all_1,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "pithos";
-  version = "1.6.2";
-
-  src = fetchFromGitHub {
-    owner = "pithos";
-    repo = "pithos";
-    tag = version;
-    hash = "sha256-3j6IoMi30BQ8WHK4BxbsW+/3XZx7rBFd47EBENa2GiQ=";
-  };
-
-  format = "other";
-
-  postPatch = ''
-    chmod +x meson_post_install.py
-    patchShebangs meson_post_install.py
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    appstream-glib
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk3
-    libnotify
-    libsecret
-    glib
-  ]
-  ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
-    gst-plugins-bad
-  ]);
-
-  propagatedBuildInputs = [
-    adwaita-icon-theme
-  ]
-  ++ (with pythonPackages; [
-    pygobject3
-    pylast
-  ]);
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Pandora Internet Radio player for GNOME";
-    mainProgram = "pithos";
-    homepage = "https://pithos.github.io/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ obadz ];
-  };
-}
diff --git a/pkgs/by-name/pi/pithos/package.nix b/pkgs/by-name/pi/pithos/package.nix
new file mode 100644
index 000000000000..e293b5b28ed0
--- /dev/null
+++ b/pkgs/by-name/pi/pithos/package.nix
@@ -0,0 +1,77 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  appstream-glib,
+  glib,
+  wrapGAppsHook3,
+  python3Packages,
+  gtk3,
+  adwaita-icon-theme,
+  gobject-introspection,
+  libnotify,
+  libsecret,
+  gst_all_1,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pithos";
+  version = "1.6.2";
+
+  src = fetchFromGitHub {
+    owner = "pithos";
+    repo = "pithos";
+    tag = version;
+    hash = "sha256-3j6IoMi30BQ8WHK4BxbsW+/3XZx7rBFd47EBENa2GiQ=";
+  };
+
+  format = "other";
+
+  postPatch = ''
+    chmod +x meson_post_install.py
+    patchShebangs meson_post_install.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    appstream-glib
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    libnotify
+    libsecret
+    glib
+  ]
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gst-plugins-bad
+  ]);
+
+  propagatedBuildInputs = [
+    adwaita-icon-theme
+  ]
+  ++ (with python3Packages; [
+    pygobject3
+    pylast
+  ]);
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Pandora Internet Radio player for GNOME";
+    mainProgram = "pithos";
+    homepage = "https://pithos.github.io/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ obadz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 681e5213b1fc..c253431db594 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12100,10 +12100,6 @@ with pkgs;
 
   inherit (pidginPackages) pidgin;
 
-  pithos = callPackage ../applications/audio/pithos {
-    pythonPackages = python3Packages;
-  };
-
   pineapple-pictures = qt6Packages.callPackage ../applications/graphics/pineapple-pictures { };
 
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
