From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/38] jellyfin-mpv-shim: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:46 +0000
Message-ID: <532002.patch.d3f052b28cc4@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/d3f052b28cc469da20bc46ad42b9622423336fbd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fda2f1053772a5daa1904e58928c7a6425430c47)
---
 .../video/jellyfin-mpv-shim/default.nix       | 127 ------------------
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 127 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 127 insertions(+), 129 deletions(-)
 delete mode 100644 pkgs/applications/video/jellyfin-mpv-shim/default.nix
 create mode 100644 pkgs/by-name/je/jellyfin-mpv-shim/package.nix

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
deleted file mode 100644
index 0f1334afafdb..000000000000
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  lib,
-  python3Packages,
-  copyDesktopItems,
-  fetchPypi,
-  gobject-introspection,
-  makeDesktopItem,
-  wrapGAppsHook3,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies = with python3Packages; [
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
-    # discord rich presence dependency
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
-      ln -s $out/${python3Packages.python.sitePackages}/jellyfin_mpv_shim/integration/jellyfin-''${s}.png \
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
index 000000000000..0f1334afafdb
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  python3Packages,
+  copyDesktopItems,
+  fetchPypi,
+  gobject-introspection,
+  makeDesktopItem,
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
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    jellyfin-apiclient-python
+    mpv
+    pillow
+    python-mpv-jsonipc
+
+    # gui dependencies
+    pystray
+    tkinter
+
+    # display_mirror dependencies
+    jinja2
+    pywebview
+
+    # discord rich presence dependency
+    pypresence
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
+      ln -s $out/${python3Packages.python.sitePackages}/jellyfin_mpv_shim/integration/jellyfin-''${s}.png \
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
index 01d9e5a70c47..bb8ab2f0ce50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1750,8 +1750,6 @@ with pkgs;
 
   intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
 
-  jellyfin-mpv-shim = callPackage ../applications/video/jellyfin-mpv-shim { };
-
   klaus = with python3Packages; toPythonApplication klaus;
 
   klipper = callPackage ../servers/klipper { };
