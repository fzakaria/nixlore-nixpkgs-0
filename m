From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/43] jellyfin-mpv-shim: migrate to by-name
Date: Mon, 11 May 2026 22:15:27 +0000
Message-ID: <519173.patch.42402198172f@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/42402198172f2e2fbd93116072fbd5cc09ce1af3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/jellyfin-mpv-shim/default.nix       | 138 ------------------
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 128 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 128 insertions(+), 140 deletions(-)
 delete mode 100644 pkgs/applications/video/jellyfin-mpv-shim/default.nix
 create mode 100644 pkgs/by-name/je/jellyfin-mpv-shim/package.nix

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
deleted file mode 100644
index 72ebac3f7f01..000000000000
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  copyDesktopItems,
-  fetchPypi,
-  gobject-introspection,
-  jellyfin-apiclient-python,
-  jinja2,
-  makeDesktopItem,
-  mpv,
-  pillow,
-  pystray,
-  python,
-  python-mpv-jsonipc,
-  pywebview,
-  setuptools,
-  tkinter,
-  wrapGAppsHook3,
-  pypresence,
-}:
-
-buildPythonApplication rec {
-  pname = "jellyfin-mpv-shim";
-  version = "2.9.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-YrwMvP66LAWKgx/yWBkWIkZtJ4a0YnhCiL7xB6fGm0E=";
-  };
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    jellyfin-apiclient-python
-    mpv
-    pillow
-    python-mpv-jsonipc
-
-    # gui dependencies
-    pystray
-    tkinter
-
-    # display_mirror dependencies
-    jinja2
-    pywebview
-
-    # discord rich presence dependencie
-    pypresence
-  ];
-
-  # override $HOME directory:
-  #   error: [Errno 13] Permission denied: '/homeless-shelter'
-  #
-  # remove jellyfin_mpv_shim/win_utils.py:
-  #   ModuleNotFoundError: No module named 'win32gui'
-  preCheck = ''
-    export HOME=$TMPDIR
-
-    rm jellyfin_mpv_shim/win_utils.py
-  '';
-
-  postPatch = ''
-    substituteInPlace jellyfin_mpv_shim/conf.py \
-      --replace-fail "check_updates: bool = True" "check_updates: bool = False" \
-      --replace-fail "notify_updates: bool = True" "notify_updates: bool = False"
-    # python-mpv renamed to mpv with 1.0.4
-    substituteInPlace setup.py \
-      --replace-fail "python-mpv" "mpv" \
-      --replace-fail "mpv-jsonipc" "python_mpv_jsonipc"
-  '';
-
-  # Install all the icons for the desktop item
-  postInstall = ''
-    for s in 16 32 48 64 128 256; do
-      mkdir -p $out/share/icons/hicolor/''${s}x''${s}/apps
-      ln -s $out/${python.sitePackages}/jellyfin_mpv_shim/integration/jellyfin-''${s}.png \
-        $out/share/icons/hicolor/''${s}x''${s}/apps/${pname}.png
-    done
-  '';
-
-  # needed for pystray to access appindicator using GI
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-  dontWrapGApps = true;
-
-  pythonImportsCheck = [ "jellyfin_mpv_shim" ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = pname;
-      desktopName = "Jellyfin MPV Shim";
-      categories = [
-        "Video"
-        "AudioVideo"
-        "TV"
-        "Player"
-      ];
-    })
-  ];
-
-  meta = {
-    homepage = "https://github.com/jellyfin/jellyfin-mpv-shim";
-    description = "Allows casting of videos to MPV via the jellyfin mobile and web app";
-    longDescription = ''
-      Jellyfin MPV Shim is a client for the Jellyfin media server which plays media in the
-      MPV media player. The application runs in the background and opens MPV only
-      when media is cast to the player. The player supports most file formats, allowing you
-      to prevent needless transcoding of your media files on the server. The player also has
-      advanced features, such as bulk subtitle updates and launching commands on events.
-    '';
-    changelog = "https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v${version}";
-    license = with lib.licenses; [
-      # jellyfin-mpv-shim
-      gpl3Only
-      mit
-
-      # shader-pack licenses (github:iwalton3/default-shader-pack)
-      # KrigBilateral, SSimDownscaler, NNEDI3
-      gpl3Plus
-      # Anime4K, FSRCNNX
-      mit
-      # Static Grain
-      unlicense
-    ];
-    maintainers = with lib.maintainers; [ jojosch ];
-    mainProgram = "jellyfin-mpv-shim";
-  };
-}
diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
new file mode 100644
index 000000000000..b7085ba6569d
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  python3Packages,
+  copyDesktopItems,
+  fetchPypi,
+  gobject-introspection,
+  makeDesktopItem,
+  python3,
+  wrapGAppsHook3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "jellyfin-mpv-shim";
+  version = "2.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-YrwMvP66LAWKgx/yWBkWIkZtJ4a0YnhCiL7xB6fGm0E=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.jellyfin-apiclient-python
+    python3Packages.mpv
+    python3Packages.pillow
+    python3Packages.python-mpv-jsonipc
+
+    # gui dependencies
+    python3Packages.pystray
+    python3Packages.tkinter
+
+    # display_mirror dependencies
+    python3Packages.jinja2
+    python3Packages.pywebview
+
+    # discord rich presence dependencie
+    python3Packages.pypresence
+  ];
+
+  # override $HOME directory:
+  #   error: [Errno 13] Permission denied: '/homeless-shelter'
+  #
+  # remove jellyfin_mpv_shim/win_utils.py:
+  #   ModuleNotFoundError: No module named 'win32gui'
+  preCheck = ''
+    export HOME=$TMPDIR
+
+    rm jellyfin_mpv_shim/win_utils.py
+  '';
+
+  postPatch = ''
+    substituteInPlace jellyfin_mpv_shim/conf.py \
+      --replace-fail "check_updates: bool = True" "check_updates: bool = False" \
+      --replace-fail "notify_updates: bool = True" "notify_updates: bool = False"
+    # python-mpv renamed to mpv with 1.0.4
+    substituteInPlace setup.py \
+      --replace-fail "python-mpv" "mpv" \
+      --replace-fail "mpv-jsonipc" "python_mpv_jsonipc"
+  '';
+
+  # Install all the icons for the desktop item
+  postInstall = ''
+    for s in 16 32 48 64 128 256; do
+      mkdir -p $out/share/icons/hicolor/''${s}x''${s}/apps
+      ln -s $out/${python3.sitePackages}/jellyfin_mpv_shim/integration/jellyfin-''${s}.png \
+        $out/share/icons/hicolor/''${s}x''${s}/apps/${pname}.png
+    done
+  '';
+
+  # needed for pystray to access appindicator using GI
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+  dontWrapGApps = true;
+
+  pythonImportsCheck = [ "jellyfin_mpv_shim" ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = pname;
+      desktopName = "Jellyfin MPV Shim";
+      categories = [
+        "Video"
+        "AudioVideo"
+        "TV"
+        "Player"
+      ];
+    })
+  ];
+
+  meta = {
+    homepage = "https://github.com/jellyfin/jellyfin-mpv-shim";
+    description = "Allows casting of videos to MPV via the jellyfin mobile and web app";
+    longDescription = ''
+      Jellyfin MPV Shim is a client for the Jellyfin media server which plays media in the
+      MPV media player. The application runs in the background and opens MPV only
+      when media is cast to the player. The player supports most file formats, allowing you
+      to prevent needless transcoding of your media files on the server. The player also has
+      advanced features, such as bulk subtitle updates and launching commands on events.
+    '';
+    changelog = "https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v${version}";
+    license = with lib.licenses; [
+      # jellyfin-mpv-shim
+      gpl3Only
+      mit
+
+      # shader-pack licenses (github:iwalton3/default-shader-pack)
+      # KrigBilateral, SSimDownscaler, NNEDI3
+      gpl3Plus
+      # Anime4K, FSRCNNX
+      mit
+      # Static Grain
+      unlicense
+    ];
+    maintainers = with lib.maintainers; [ jojosch ];
+    mainProgram = "jellyfin-mpv-shim";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3ff0b14b858..d1b5b9cec82a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1792,8 +1792,6 @@ with pkgs;
 
   intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
 
-  jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
-
   klaus = with python3Packages; toPythonApplication klaus;
 
   klipper = callPackage ../servers/klipper { };
