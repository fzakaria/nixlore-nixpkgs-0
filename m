From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/38] plex-mpv-shim: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:47 +0000
Message-ID: <532002.patch.d4d55dd65a22@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/d4d55dd65a2296f75b13db06c708e0db16fdecd7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51277308b520ed1b144d77e550f839685d538c72)
---
 .../video/plex-mpv-shim/default.nix           | 57 -------------------
 pkgs/by-name/pl/plex-mpv-shim/package.nix     | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/video/plex-mpv-shim/default.nix
 create mode 100644 pkgs/by-name/pl/plex-mpv-shim/package.nix

diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
deleted file mode 100644
index 7861f5be7edc..000000000000
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  wrapGAppsHook3,
-  gobject-introspection,
-  mpv-shim-default-shaders,
-}:
-
-python3Packages.buildPythonApplication {
-  pname = "plex-mpv-shim";
-  version = "1.11.0-unstable-2025-03-17";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "iwalton3";
-    repo = "plex-mpv-shim";
-    rev = "fb1f1f3325285e33f9ce3425e9361f5f99277d9a"; # Fetch from this commit to include fixes for python library issues. Should be reverted to release 1.12.0
-    hash = "sha256-tk+bIS93Y726sbrRXEyS7+4ku+g40Z7Aj0++wItjW2s=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    mpv
-    requests
-    python-mpv-jsonipc
-    pystray
-    tkinter
-  ];
-
-  # needed for pystray to access appindicator using GI
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-  dontWrapGApps = true;
-
-  postInstall = ''
-    # put link to shaders where upstream package expects them
-    ln -s ${mpv-shim-default-shaders}/share/mpv-shim-default-shaders $out/${python3Packages.python.sitePackages}/plex_mpv_shim/default_shader_pack
-  '';
-
-  # does not contain tests
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/iwalton3/plex-mpv-shim";
-    description = "Allows casting of videos to MPV via the Plex mobile and web app";
-    maintainers = with lib.maintainers; [ devusb ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "plex-mpv-shim";
-  };
-}
diff --git a/pkgs/by-name/pl/plex-mpv-shim/package.nix b/pkgs/by-name/pl/plex-mpv-shim/package.nix
new file mode 100644
index 000000000000..7861f5be7edc
--- /dev/null
+++ b/pkgs/by-name/pl/plex-mpv-shim/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gobject-introspection,
+  mpv-shim-default-shaders,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "plex-mpv-shim";
+  version = "1.11.0-unstable-2025-03-17";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "iwalton3";
+    repo = "plex-mpv-shim";
+    rev = "fb1f1f3325285e33f9ce3425e9361f5f99277d9a"; # Fetch from this commit to include fixes for python library issues. Should be reverted to release 1.12.0
+    hash = "sha256-tk+bIS93Y726sbrRXEyS7+4ku+g40Z7Aj0++wItjW2s=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    mpv
+    requests
+    python-mpv-jsonipc
+    pystray
+    tkinter
+  ];
+
+  # needed for pystray to access appindicator using GI
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+  dontWrapGApps = true;
+
+  postInstall = ''
+    # put link to shaders where upstream package expects them
+    ln -s ${mpv-shim-default-shaders}/share/mpv-shim-default-shaders $out/${python3Packages.python.sitePackages}/plex_mpv_shim/default_shader_pack
+  '';
+
+  # does not contain tests
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/iwalton3/plex-mpv-shim";
+    description = "Allows casting of videos to MPV via the Plex mobile and web app";
+    maintainers = with lib.maintainers; [ devusb ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "plex-mpv-shim";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb8ab2f0ce50..cacb4d248783 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9710,8 +9710,6 @@ with pkgs;
 
   inherit (pidginPackages) pidgin;
 
-  plex-mpv-shim = callPackage ../applications/video/plex-mpv-shim { };
-
   # perhaps there are better apps for this task? It's how I had configured my previous system.
   # And I don't want to rewrite all rules
   profanity = callPackage ../applications/networking/instant-messengers/profanity (
